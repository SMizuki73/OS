#include "include/types.h"
#include "include/riscv.h"
#include "include/defs.h"
#include "include/param.h"
#include "include/memlayout.h"
#include "include/spinlock.h"
#include "include/proc.h"
#include "include/syscall.h"
#include "include/timer.h"
#include "include/kalloc.h"
#include "include/string.h"
#include "include/printf.h"

extern int exec(char *path, char **argv);
extern int copyout2(uint64 dstva, char *src, uint64 len);

uint64
sys_exec(void)
{
  char path[FAT32_MAX_PATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  if(argstr(0, path, FAT32_MAX_PATH) < 0 || argaddr(1, &uargv) < 0){
    return -1;
  }
  memset(argv, 0, sizeof(argv));
  for(i=0;; i++){
    if(i >= NELEM(argv)){
      goto bad;
    }
    if(fetchaddr(uargv+sizeof(uint64)*i, (uint64*)&uarg) < 0){
      goto bad;
    }
    if(uarg == 0){
      argv[i] = 0;
      break;
    }
    argv[i] = kalloc();
    if(argv[i] == 0)
      goto bad;
    if(fetchstr(uarg, argv[i], PGSIZE) < 0)
      goto bad;
  }

  int ret = exec(path, argv);

  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    kfree(argv[i]);

  return ret;

 bad:
  for(i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    kfree(argv[i]);
  return -1;
}

uint64
sys_exit(void)
{
  int n;
  if(argint(0, &n) < 0)
    return -1;
  exit(n);
  return 0;  // not reached
}

uint64
sys_getpid(void)
{
  return myproc()->pid;
}

uint64
sys_fork(void)
{
  return clone(17, 0);
}

uint64
sys_wait4(void)
{
  int pid, options;
  uint64 status_addr;
  
  // wait4 有 4 个参数，但我们实际上只用到前 3 个 (rusage 用不到)
  if(argint(0, &pid) < 0 || argaddr(1, &status_addr) < 0 || argint(2, &options) < 0)
    return -1;
    
  return wait4(pid, status_addr, options);
}

// 为了兼容单纯的 wait 系统调用 (SYS_wait 3)
uint64
sys_wait(void)
{
  uint64 status_addr;
  if(argaddr(0, &status_addr) < 0)
    return -1;
  // wait 相当于 wait4(-1, status_addr, 0)
  return wait4(-1, status_addr, 0);
}

uint64
sys_sbrk(void)
{
  int addr;
  int n;

  if(argint(0, &n) < 0)
    return -1;
  addr = myproc()->sz;
  if(growproc(n) < 0)
    return -1;
  return addr;
}

uint64
sys_sleep(void)
{
  int n;
  uint ticks0;
#ifdef SCHEDULER_MLFQ
  int slept = 0;
#endif

  if(argint(0, &n) < 0)
    return -1;
  acquire(&tickslock);
  ticks0 = ticks;
  while(ticks - ticks0 < n){
    if(myproc()->killed){
#ifdef SCHEDULER_MLFQ
      slept = ticks - ticks0;
#endif
      release(&tickslock);
#ifdef SCHEDULER_MLFQ
      if(slept > 0)
        mlfq_account_sleep(myproc(), slept);
#endif
      return -1;
    }
    sleep(&ticks, &tickslock);
  }
  release(&tickslock);
#ifdef SCHEDULER_MLFQ
  slept = ticks - ticks0;
  if(slept > 0)
    mlfq_account_sleep(myproc(), slept);
#endif
  return 0;
}

uint64
sys_kill(void)
{
  int pid;

  if(argint(0, &pid) < 0)
    return -1;
  return kill(pid);
}

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
  uint xticks;

  acquire(&tickslock);
  xticks = ticks;
  release(&tickslock);
  return xticks;
}

uint64
sys_trace(void)
{
  int mask;
  if(argint(0, &mask) < 0) {
    return -1;
  }
  myproc()->tmask = mask;
  return 0;
}

// 定义所需的结构体 (如果你的 types.h 里已经有了，这里可以不写)
struct tms {
  uint64 tms_utime;  // 用户 CPU 时间
  uint64 tms_stime;  // 系统 CPU 时间
  uint64 tms_cutime; // 已终止子进程的用户 CPU 时间
  uint64 tms_cstime; // 已终止子进程的系统 CPU 时间
};

struct utsname {
  char sysname[65];
  char nodename[65];
  char release[65];
  char version[65];
  char machine[65];
  char domainname[65];
};

// 1. 实现 sys_times
uint64
sys_times(void)
{
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    return -1;

  struct tms t;
  extern uint ticks; // 使用内核的全局时钟计数器

  t.tms_utime = ticks;
  t.tms_stime = ticks;
  t.tms_cutime = 0;
  t.tms_cstime = 0;

  // 使用你们项目专属的 copyout2
  if (copyout2(addr, (char *)&t, sizeof(t)) < 0) {
    return -1;
  }
  return ticks; // times 成功时通常返回经过的时钟滴答数
}

// 2. 实现 sys_uname
uint64
sys_uname(void)
{
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    return -1;

  struct utsname un = {
    "xv6-k210", "none", "5.0", "rev5", "riscv64", "none"
  };

  if (copyout2(addr, (char *)&un, sizeof(un)) < 0) {
    return -1;
  }
  return 0; // 成功返回 0
} 

uint64
sys_getppid(void)
{
  struct proc *p = myproc();
  uint64 ppid;

  acquire(&p->lock);
  if(p->parent){
    ppid = p->parent->pid;
  } else {
    ppid = 0; // 如果没有父进程（比如 init 进程本身），按规矩返回 0
  }
  release(&p->lock);

  return ppid;
}

uint64
sys_sched_yield(void)
{
  yield();
  return 0; // 成功让出后返回 0
}

uint64
sys_clone(void)
{
  uint64 flags, stack;
  // 获取参数
  if(argint(0, (int*)&flags) < 0 || argaddr(1, &stack) < 0)
    return -1;
  
  return clone(flags, stack);
}

// kernel/sysproc.c

uint64
sys_brk(void)
{
  uint64 n_addr;
  struct proc *p = myproc();
  uint64 old_sz = p->sz;

  // 1. 提取用户传来的目标绝对地址
  if(argaddr(0, &n_addr) < 0)
    return old_sz;

  // 2. 如果目标地址为 0，按照手册要求返回当前堆顶
  if(n_addr == 0)
    return old_sz;

  // 3. 如果目标地址小于当前的 sz，说明是缩容；大于则是扩容
  // growproc 内部会处理正负增量，并完成页面分配或释放
  if(growproc(n_addr - old_sz) < 0)
    return old_sz; // 失败则返回原地址

  // 4. 成功后，p->sz 已经被 growproc 更新，返回新的堆顶
  return p->sz;
}


struct timeval_k {
  uint64 sec;
  uint64 usec;
};

uint64
sys_gettimeofday(void)
{
  uint64 addr;
  if(argaddr(0, &addr) < 0)
    return -1;

  acquire(&tickslock);
  uint t = ticks;
  release(&tickslock);

  struct timeval_k tv;
  uint64 usec = (uint64)t * 5000;
  tv.sec = usec / 1000000;
  tv.usec = usec % 1000000;

  if(copyout2(addr, (char *)&tv, sizeof(tv)) < 0)
    return -1;
  return 0;
}

uint64
sys_nanosleep(void)
{
  uint64 req_addr;
  if(argaddr(0, &req_addr) < 0)
    return -1;

  struct timeval_k req;
  if(copyin2((char *)&req, req_addr, sizeof(req)) < 0)
    return -1;

  uint64 wait_ticks = req.sec * 200 + (req.usec + 4999) / 5000;
  acquire(&tickslock);
  uint ticks0 = ticks;
  while(ticks - ticks0 < wait_ticks){
    if(myproc()->killed){
      release(&tickslock);
      return -1;
    }
    sleep(&ticks, &tickslock);
  }
  release(&tickslock);
  return 0;
}

uint64
sys_mmap(void)
{
  uint64 addr, len;
  int prot, flags, fd, offset;
  struct proc *p = myproc();

  if (argaddr(0, &addr) < 0 || argaddr(1, &len) < 0 ||
      argint(2, &prot) < 0 || argint(3, &flags) < 0 ||
      argint(4, &fd) < 0 || argint(5, &offset) < 0)
    return -1;

  if (len == 0 || offset % PGSIZE != 0)
    return -1;
  if (flags & MAP_FIXED)
    return -1;               // 我们不支持指定地址或固定映射

  len = PGROUNDUP(len);      // 向上取整到页大小

  // 找一个空闲的 VMA 槽
  struct vma *v = 0;
  for (int i = 0; i < NVMA; i++) {
    if (!p->vmas[i].valid) {
      v = &p->vmas[i];
      break;
    }
  }
  if (v == 0)
    return -1;               // VMA 槽已满

  // 从 MMAPBASE 向下分配虚拟地址
  uint64 va = mmap_find_addr(p, len);
  if (va == 0)
    return -1;

  struct file *f = 0;
  if (!(flags & MAP_ANONYMOUS)) {
    if (fd < 0 || fd >= NOFILE || (f = p->ofile[fd]) == 0)
      return -1;
  }

  v->start = va;
  v->end   = va + len;
  v->prot  = prot;
  v->flags = flags;
  v->offset = offset;
  if (f) {
    v->vm_file = filedup(f);   // 增加文件引用计数
  } else {
    v->vm_file = 0;
  }
  v->valid = 1;

  return va;                   // 返回映射的起始地址
}

uint64
sys_munmap(void)
{
  uint64 addr;
  int len;
  struct proc *p = myproc();

  if (argaddr(0, &addr) < 0 || argint(1, &len) < 0)
    return -1;

  if (addr % PGSIZE != 0)
    return -1;
  len = PGROUNDUP(len);
  if (len == 0)
    return 0;                 // 0 长度视为成功

  // 查找完全匹配的 VMA（简化版，不支持分裂）
  for (int i = 0; i < NVMA; i++) {
    struct vma *v = &p->vmas[i];
    if (v->valid && v->start == addr && (v->end - v->start) == len) {
      vma_writeback(p, v);    // 写回共享映射

      int do_free = (v->flags & MAP_SHARED) ? 0 : 1;
      vmunmap(p->pagetable, addr, len / PGSIZE, do_free);

      if (v->vm_file) {
        fileclose(v->vm_file);
        v->vm_file = 0;
      }
      v->valid = 0;
      return 0;
    }
  }
  return -1;                  // 未找到匹配的映射
}
#ifdef SCHEDULER_RR
uint64
sys_set_timeslice(void)
{
  int timeslice;
  if(argint(0, &timeslice) < 0 || timeslice < 1)
    return -1;
  struct proc *p = myproc();
  acquire(&p->lock);
  p->timeslice = timeslice;
  p->slice_remaining = timeslice;
  release(&p->lock);
  yield();
  return 0;
}
#endif

#if defined(SCHEDULER_PRIORITY) || defined(SCHEDULER_MLFQ)
uint64
sys_set_priority(void)
{
  int priority;
  if(argint(0, &priority) < 0)
    return -1;
  struct proc *p = myproc();
#ifdef SCHEDULER_PRIORITY
  if(priority < 0)
    return -1;
  acquire(&p->lock);
  p->priority = priority;
  release(&p->lock);
#endif
#ifdef SCHEDULER_MLFQ
  acquire(&p->lock);
  p->priority = mlfq_clamp_priority(priority);
  p->base_priority = p->priority;
  p->ticks_used = 0;
  p->eval_ticks = 0;
  p->cpu_ticks = 0;
  p->sleep_ticks = 0;
  release(&p->lock);
#endif
  yield();
  return 0;
}

uint64
sys_get_priority(void)
{
  struct proc *p = myproc();
  acquire(&p->lock);
  int priority = p->priority;
  release(&p->lock);
  return priority;
}
#endif
