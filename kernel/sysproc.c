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

uint64
sys_brk(void)
{
  uint64 target_addr;
  struct proc *p = myproc();
  uint64 current_sz = p->sz; // 获取当前堆顶位置

  // 获取参数 addr
  if(argaddr(0, &target_addr) < 0)
    return current_sz; // 获取参数失败，返回当前大小

  //brk(0) 直接返回当前堆位置
  if(target_addr == 0)
    return current_sz;

  // xv6 的 growproc 是按“增量”分配的 (正数扩容，负数缩容)
  // 而 brk 传入的是“目标绝对地址”，需要做个减法转换
  if(target_addr > current_sz) {
    // 扩大内存
    if(growproc(target_addr - current_sz) < 0) {
      return current_sz; // 分配失败，返回原来的堆位置
    }
  } else if (target_addr < current_sz) {
    // 缩小内存
    // xv6-k210 的 growproc 支持传入负数来缩减内存
    if(growproc(target_addr - current_sz) < 0) {
      return current_sz; 
    }
  }

  // 成功后，返回全新的堆顶位置
  return p->sz; 
}