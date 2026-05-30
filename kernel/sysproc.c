
#include "include/types.h"
#include "include/riscv.h"
#include "include/param.h"
#include "include/memlayout.h"
#include "include/spinlock.h"
#include "include/proc.h"
#include "include/syscall.h"
#include "include/timer.h"
#include "include/kalloc.h"
#include "include/string.h"
#include "include/printf.h"

#define PROT_NONE       0x0
#define PROT_READ       0x1
#define PROT_WRITE      0x2
#define PROT_EXEC       0x4
#define MAP_PRIVATE     0x1
#define MAP_ANONYMOUS   0x2

extern int exec(char *path, char **argv);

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
  return fork();
}

uint64
sys_wait(void)
{
  uint64 p;
  if(argaddr(0, &p) < 0)
    return -1;
  return wait(p);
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

  if(argint(0, &n) < 0)
    return -1;
  acquire(&tickslock);
  ticks0 = ticks;
  while(ticks - ticks0 < n){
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

// 辅助函数：根据地址查找所属的VMA
struct VMA*
find_vma(struct proc *p, uint64 va) {
  struct VMA *vma = p->head.vm_next;
  while (vma != &p->head) {
    if (va >= vma->vm_start && va < vma->vm_end)
      return vma;
    vma = vma->vm_next;
  }
  return 0;
}

// 辅助函数：在VMA中获取页面索引
int
get_page_index(struct VMA *vma, uint64 va) {
  uint64 offset = va - vma->vm_start;
  return offset / PGSIZE;
}

uint64
sys_set_max_page_in_mem(void)
{
  int n;
  if(argint(0, &n) < 0) return -1;
  myproc()->max_page_in_mem = n;
  return 0;
}

uint64
sys_get_swap_count(void)
{
  return myproc()->swap_count;
}

uint64
sys_lru_access_notify(void)
{
  uint64 va;
  if(argaddr(0, &va) < 0) return -1;
  struct proc *p = myproc();
  struct VMA *vma = find_vma(p, va);
  if(!vma) return -1;
  int idx = get_page_index(vma, va);
  if(idx < 0 || idx >= MAX_PAGES_PER_VMA) return -1;
  // 更新该页面的访问时间（使用当前时钟滴答数）
  vma->page_time[idx] = ticks;   // ticks 是全局时钟，需在trap.c中引入extern
  return 0;
}