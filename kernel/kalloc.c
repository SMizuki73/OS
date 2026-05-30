// Physical memory allocator, for user processes,
// kernel stacks, page-table pages,
// and pipe buffers. Allocates whole 4096-byte pages.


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

struct refcount {
  struct spinlock lock;
  int cnt[PHYSTOP / PGSIZE];
} ref;

struct {
  struct spinlock lock;
  struct run *freelist;
  uint64 npage;
  uint64 total_pages;
} kmem;

void
ref_init(void)
{
  initlock(&ref.lock, "ref");
  for(int i = 0; i < PHYSTOP / PGSIZE; i++)
    ref.cnt[i] = 0;
}

void
incref(uint64 pa)
{
  int idx = pa / PGSIZE;
  acquire(&ref.lock);
  ref.cnt[idx]++;
  release(&ref.lock);
}

int
decref(uint64 pa)
{
  int idx = pa / PGSIZE;
  int newref = 0;
  acquire(&ref.lock);
  if (ref.cnt[idx] > 0) {
    ref.cnt[idx]--;
    newref = ref.cnt[idx];
  }
  release(&ref.lock);
  return newref;   // 返回减少后的计数
}

int
getref(uint64 pa)
{
  int idx = pa / PGSIZE;
  int r;
  acquire(&ref.lock);
  r = ref.cnt[idx];
  release(&ref.lock);
  return r;
}

void
kinit()
{
  initlock(&kmem.lock, "kmem");
  ref_init();   // 初始化引用计数（包括锁和数组清零）
  
  kmem.freelist = 0;
  kmem.npage = 0;
  uint64 start = (uint64)PGROUNDUP((uint64)kernel_end);
  kmem.total_pages = (PHYSTOP - start) / PGSIZE;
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
  if(((uint64)pa % PGSIZE) != 0 || (char*)pa < kernel_end || (uint64)pa >= PHYSTOP)
    panic("kfree");

  if (decref((uint64)pa) > 0)
    return;

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);

  struct run *r = (struct run*)pa;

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

  if(r){
    memset((char*)r, 5, PGSIZE); // fill with junk
    int idx = (uint64)r / PGSIZE;
    acquire(&ref.lock);
    ref.cnt[idx] = 1;
    release(&ref.lock);
  }
  return (void*)r;
}

uint64
freemem_amount(void)
{
  return kmem.npage << PGSHIFT;
}

uint64
get_pgcnt(void)
{
  uint64 cnt;
  acquire(&kmem.lock);
  cnt = kmem.total_pages - kmem.npage;
  release(&kmem.lock);
  return cnt;
}