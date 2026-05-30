// Physical memory allocator, for user processes,
// kernel stacks, page-table pages,
// and pipe buffers. Allocates whole 4096-byte pages.
#define NSWAP 128

#include "include/types.h"
#include "include/param.h"
#include "include/memlayout.h"
#include "include/riscv.h"
#include "include/spinlock.h"
#include "include/kalloc.h"
#include "include/string.h"
#include "include/printf.h"

void freerange(void *pa_start, void *pa_end);

extern char kernel_end[]; // first address after kernel.

struct run {
  struct run *next;
};

struct {
  struct spinlock lock;
  struct run *freelist;
  uint64 npage;
} kmem;

struct swap_slot {
  int used;                 // 是否被占用
  int pid;                  // 所属进程pid
  uint64 va;                // 对应的虚拟地址
  char data[PGSIZE];        // 页面数据
};

static struct swap_slot swap_region[NSWAP];
static struct spinlock swap_lock;

void
swap_init(void)
{
  initlock(&swap_lock, "swap_lock");
  for(int i=0; i<NSWAP; i++) {
    swap_region[i].used = 0;
  }
}

// 分配一个空闲槽位，返回索引，失败返回-1
int
alloc_global_swap_slot(int pid, uint64 va)
{
  acquire(&swap_lock);
  for(int i=0; i<NSWAP; i++) {
    if(!swap_region[i].used) {
      swap_region[i].used = 1;
      swap_region[i].pid = pid;
      swap_region[i].va = va;
      release(&swap_lock);
      return i;
    }
  }
  release(&swap_lock);
  return -1;
}

// 释放指定槽位
void
free_global_swap_slot(int slot)
{
  if(slot<0 || slot>=NSWAP) return;
  acquire(&swap_lock);
  swap_region[slot].used = 0;
  release(&swap_lock);
}

// 将物理页内容写入交换区槽位
void
swap_out(int slot, void* pa)
{
  if(slot<0 || slot>=NSWAP) panic("swap_out: bad slot");
  acquire(&swap_lock);
  memmove(swap_region[slot].data, pa, PGSIZE);
  release(&swap_lock);
}

// 从交换区槽位读入物理页
void
swap_in(int slot, void* pa)
{
  if(slot<0 || slot>=NSWAP) panic("swap_in: bad slot");
  acquire(&swap_lock);
  memmove(pa, swap_region[slot].data, PGSIZE);
  release(&swap_lock);
}

void
kinit()
{
  initlock(&kmem.lock, "kmem");
  kmem.freelist = 0;
  kmem.npage = 0;
  swap_init();
  freerange(kernel_end, (void*)PHYSTOP);
  #ifdef DEBUG
  printf("kernel_end: %p, phystop: %p\n", kernel_end, (void*)PHYSTOP);
  printf("kinit\n");
  #endif
}

void
freerange(void *pa_start, void *pa_end)
{
  char *p;
  p = (char*)PGROUNDUP((uint64)pa_start);
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE)
    kfree(p);
}

// Free the page of physical memory pointed at by v,
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(void *pa)
{
  struct run *r;
  
  if(((uint64)pa % PGSIZE) != 0 || (char*)pa < kernel_end || (uint64)pa >= PHYSTOP)
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);

  r = (struct run*)pa;

  acquire(&kmem.lock);
  r->next = kmem.freelist;
  kmem.freelist = r;
  kmem.npage++;
  release(&kmem.lock);
}

// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *
kalloc(void)
{
  struct run *r;

  acquire(&kmem.lock);
  r = kmem.freelist;
  if(r) {
    kmem.freelist = r->next;
    kmem.npage--;
  }
  release(&kmem.lock);

  if(r)
    memset((char*)r, 5, PGSIZE); // fill with junk
  return (void*)r;
}

uint64
freemem_amount(void)
{
  return kmem.npage << PGSHIFT;
}
