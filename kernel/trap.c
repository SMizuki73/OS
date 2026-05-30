#include "include/kalloc.h"
#include "include/types.h"
#include "include/param.h"
#include "include/memlayout.h"
#include "include/riscv.h"
#include "include/spinlock.h"
#include "include/proc.h"
#include "include/sbi.h"
#include "include/plic.h"
#include "include/trap.h"
#include "include/syscall.h"
#include "include/printf.h"
#include "include/console.h"
#include "include/timer.h"
#include "include/disk.h"
#include "include/string.h"
#include "include/vm.h"

extern char trampoline[], uservec[], userret[];
extern uint ticks; 

// in kernelvec.S, calls kerneltrap().
extern void kernelvec();

int devintr();

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
  w_stvec((uint64)kernelvec);
  w_sstatus(r_sstatus() | SSTATUS_SIE);
  // enable supervisor-mode timer interrupts.
  w_sie(r_sie() | SIE_SEIE | SIE_SSIE | SIE_STIE);
  set_next_timeout();
  #ifdef DEBUG
  printf("trapinithart\n");
  #endif
}

// 查找VMA
static struct VMA*
find_vma(struct proc *p, uint64 va) {
  struct VMA *vma = p->head.vm_next;
  while(vma != &p->head) {
    if(va >= vma->vm_start && va < vma->vm_end)
      return vma;
    vma = vma->vm_next;
  }
  return 0;
}

// 获取当前 mmap 区域已分配的物理页数
static int
get_mmap_inmem_pages(struct proc *p) {
  int cnt = 0;
  struct VMA *vma = p->head.vm_next;
  while(vma != &p->head) {
    int npages = (vma->vm_end - vma->vm_start) / PGSIZE;
    for(int i=0; i<npages && i<MAX_PAGES_PER_VMA; i++) {
      if(vma->page_status[i] == PAGE_IN_MEM) cnt++;
    }
    vma = vma->vm_next;
  }
  return cnt;
}

// FIFO 选受害者
static int
select_victim_fifo(struct proc *p, struct VMA **out_vma, int *out_idx) {
  uint64 oldest = ~0UL;
  struct VMA *victim_vma = 0;
  int victim_idx = -1;
  struct VMA *vma = p->head.vm_next;
  while(vma != &p->head) {
    int npages = (vma->vm_end - vma->vm_start) / PGSIZE;
    for(int i=0; i<npages && i<MAX_PAGES_PER_VMA; i++) {
      if(vma->page_status[i] == PAGE_IN_MEM && vma->page_time[i] < oldest) {
        oldest = vma->page_time[i];
        victim_vma = vma;
        victim_idx = i;
      }
    }
    vma = vma->vm_next;
  }
  if(victim_vma) { *out_vma = victim_vma; *out_idx = victim_idx; return 0; }
  return -1;
}

// LRU 选受害者（实际由 lru_access_notify 更新 page_time）
#ifdef ALGO_LRU
static int
select_victim_lru(struct proc *p, struct VMA **out_vma, int *out_idx) {
  // 与 FIFO 实现相同，因为 page_time 在 LRU 中记录的是访问时间
  return select_victim_fifo(p, out_vma, out_idx);
}
#endif

// 换出
static void
swap_out_page(struct proc *p, struct VMA *vma, int idx) {
  uint64 va = vma->vm_start + idx * PGSIZE;
  pte_t *pte = walk(p->pagetable, va, 0);
  if(pte == 0 || (*pte & PTE_V) == 0) panic("swap_out_page");
  uint64 pa = PTE2PA(*pte);
  int slot = alloc_global_swap_slot(p->pid, va);
  if(slot < 0) panic("swap_out_page: no swap slot");
  swap_out(slot, (void*)pa);
  kfree((void*)pa);
  *pte = 0;
  vma->page_status[idx] = PAGE_IN_SWAP;
  vma->page_swap_slot[idx] = slot;      // 存储槽位
  p->swap_count++;
}

// 换入
static void
swap_in_page(struct proc *p, struct VMA *vma, int idx) {
  uint64 va = vma->vm_start + idx * PGSIZE;
  int slot = vma->page_swap_slot[idx];
  char *mem = kalloc();
  if(!mem) panic("swap_in_page");
  swap_in(slot, mem);
  if(mappages(p->pagetable, va, PGSIZE, (uint64)mem, PTE_R|PTE_W|PTE_U) != 0)
    panic("swap_in_page: mappages");
  free_global_swap_slot(slot);
  vma->page_status[idx] = PAGE_IN_MEM;
  vma->page_time[idx] = ticks;           // 记录进入内存的时间（FIFO 用）
}

// 处理 mmap 缺页
static int
handle_mmap_page_fault(uint64 va) {
  struct proc *p = myproc();
  struct VMA *vma = find_vma(p, va);
  if(!vma) return -1;
  int idx = (va - vma->vm_start) / PGSIZE;
  if(idx < 0 || idx >= MAX_PAGES_PER_VMA) return -1;

  if(vma->page_status[idx] == PAGE_IN_MEM) return 0;
  if(vma->page_status[idx] == PAGE_IN_SWAP) {
    swap_in_page(p, vma, idx);
    return 0;
  }
  if(vma->page_status[idx] == PAGE_UNUSED) {
    if(p->max_page_in_mem > 0 && get_mmap_inmem_pages(p) >= p->max_page_in_mem) {
      struct VMA *victim_vma;
      int victim_idx;
      int ret;
#ifdef ALGO_FIFO
      ret = select_victim_fifo(p, &victim_vma, &victim_idx);
#elif defined(ALGO_LRU)
      ret = select_victim_lru(p, &victim_vma, &victim_idx);
#else
      ret = select_victim_fifo(p, &victim_vma, &victim_idx);
#endif
      if(ret == 0)
        swap_out_page(p, victim_vma, victim_idx);
      else
        panic("no victim page");
    }
    char *mem = kalloc();
    if(!mem) return -1;
    memset(mem, 0, PGSIZE);
    if(mappages(p->pagetable, va & ~(PGSIZE-1), PGSIZE, (uint64)mem, PTE_R|PTE_W|PTE_U) != 0) {
      kfree(mem);
      return -1;
    }
    vma->page_status[idx] = PAGE_IN_MEM;
    vma->page_time[idx] = ticks;   // 首次进入内存的时间
    return 0;
  }
  return -1;
}

//
// handle an interrupt, exception, or system call from user space.
// called from trampoline.S
//
void
usertrap(void)
{
  int which_dev = 0;
  if((r_sstatus() & SSTATUS_SPP) != 0)
    panic("usertrap: not from user mode");
  w_stvec((uint64)kernelvec);
  struct proc *p = myproc();
  p->trapframe->epc = r_sepc();
  
  if(r_scause() == 8){
    if(p->killed) exit(-1);
    p->trapframe->epc += 4;
    intr_on();
    syscall();
  } 
  else if((which_dev = devintr()) != 0){
    // ok
  } 
  else if (r_scause() == 13 || r_scause() == 15) {
    uint64 va = r_stval();
    if (handle_mmap_page_fault(va) != 0) {
      p->killed = 1;
    }
  } else {
    printf("usertrap(): unexpected scause %p pid=%d\n", r_scause(), p->pid);
    printf("            sepc=%p stval=%p\n", r_sepc(), r_stval());
    p->killed = 1;
  }
  if(p->killed) exit(-1);
  if(which_dev == 2) yield();
  usertrapret();
}

//
// return to user space
//
void
usertrapret(void)
{
  struct proc *p = myproc();

  intr_off();

  w_stvec(TRAMPOLINE + (uservec - trampoline));

  p->trapframe->kernel_satp = r_satp();         
  p->trapframe->kernel_sp = p->kstack + PGSIZE;
  p->trapframe->kernel_trap = (uint64)usertrap;
  p->trapframe->kernel_hartid = r_tp();

  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP;
  x |= SSTATUS_SPIE;
  w_sstatus(x);

  w_sepc(p->trapframe->epc);

  uint64 satp = MAKE_SATP(p->pagetable);

  uint64 fn = TRAMPOLINE + (userret - trampoline);
  ((void (*)(uint64,uint64))fn)(TRAPFRAME, satp);
}

// interrupts and exceptions from kernel code go here via kernelvec,
// on whatever the current kernel stack is.
void 
kerneltrap() {
  int which_dev = 0;
  uint64 sepc = r_sepc();
  uint64 sstatus = r_sstatus();
  uint64 scause = r_scause();
  
  if((sstatus & SSTATUS_SPP) == 0)
    panic("kerneltrap: not from supervisor mode");
  if(intr_get() != 0)
    panic("kerneltrap: interrupts enabled");

  if((which_dev = devintr()) == 0){
    printf("\nscause %p\n", scause);
    printf("sepc=%p stval=%p hart=%d\n", r_sepc(), r_stval(), r_tp());
    struct proc *p = myproc();
    if (p != 0) {
      printf("pid: %d, name: %s\n", p->pid, p->name);
    }
    panic("kerneltrap");
  }
  
  if(which_dev == 2 && myproc() != 0 && myproc()->state == RUNNING) {
    yield();
  }
  w_sepc(sepc);
  w_sstatus(sstatus);
}

int devintr(void) {
	uint64 scause = r_scause();

	#ifdef QEMU 
	if ((0x8000000000000000L & scause) && 9 == (scause & 0xff)) 
	#else 
	if (0x8000000000000001L == scause && 9 == r_stval()) 
	#endif 
	{
		int irq = plic_claim();
		if (UART_IRQ == irq) {
			int c = sbi_console_getchar();
			if (-1 != c) {
				consoleintr(c);
			}
		}
		else if (DISK_IRQ == irq) {
			disk_intr();
		}
		else if (irq) {
			printf("unexpected interrupt irq = %d\n", irq);
		}

		if (irq) { plic_complete(irq);}

		#ifndef QEMU 
		w_sip(r_sip() & ~2);
		sbi_set_mie();
		#endif 

		return 1;
	}
	else if (0x8000000000000005L == scause) {
		timer_tick();
		return 2;
	}
	else { return 0;}
}

void trapframedump(struct trapframe *tf)
{
  printf("a0: %p\t", tf->a0);
  printf("a1: %p\t", tf->a1);
  printf("a2: %p\t", tf->a2);
  printf("a3: %p\n", tf->a3);
  printf("a4: %p\t", tf->a4);
  printf("a5: %p\t", tf->a5);
  printf("a6: %p\t", tf->a6);
  printf("a7: %p\n", tf->a7);
  printf("t0: %p\t", tf->t0);
  printf("t1: %p\t", tf->t1);
  printf("t2: %p\t", tf->t2);
  printf("t3: %p\n", tf->t3);
  printf("t4: %p\t", tf->t4);
  printf("t5: %p\t", tf->t5);
  printf("t6: %p\t", tf->t6);
  printf("s0: %p\n", tf->s0);
  printf("s1: %p\t", tf->s1);
  printf("s2: %p\t", tf->s2);
  printf("s3: %p\t", tf->s3);
  printf("s4: %p\n", tf->s4);
  printf("s5: %p\t", tf->s5);
  printf("s6: %p\t", tf->s6);
  printf("s7: %p\t", tf->s7);
  printf("s8: %p\n", tf->s8);
  printf("s9: %p\t", tf->s9);
  printf("s10: %p\t", tf->s10);
  printf("s11: %p\t", tf->s11);
  printf("ra: %p\n", tf->ra);
  printf("sp: %p\t", tf->sp);
  printf("gp: %p\t", tf->gp);
  printf("tp: %p\t", tf->tp);
  printf("epc: %p\n", tf->epc);
}