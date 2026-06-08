#include "include/types.h"
#include "include/param.h"
#include "include/memlayout.h"
#include "include/riscv.h"
#include "include/spinlock.h"
#include "include/kalloc.h"
#include "include/string.h"
#include "include/printf.h"

void freerange(void *pa_start, void *pa_end);

extern char kernel_end[];

struct run {
  struct run *next;
};

#define MAX_REF_PAGES 65536

struct {
  struct spinlock lock;
  struct run *freelist;
  uint64 npage;
  uint64 total_pages;
  uint64 start;
  uint64 ref_cnt[MAX_REF_PAGES];
} kmem;

void
kinit()
{
  initlock(&kmem.lock, "kmem");
  kmem.freelist = 0;
  kmem.npage = 0;
  kmem.start = (uint64)PGROUNDUP((uint64)kernel_end);
  kmem.total_pages = (PHYSTOP - kmem.start) / PGSIZE;

  if (kmem.total_pages > MAX_REF_PAGES)
    panic("kinit: not enough ref_cnt array size");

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
  for(; p + PGSIZE <= (char*)pa_end; p += PGSIZE) {
    acquire(&kmem.lock);
    uint64 idx = ((uint64)p - kmem.start) >> PGSHIFT;
    kmem.ref_cnt[idx] = 1;
    release(&kmem.lock);
    kfree(p);
  }
}

void
kfree(void *pa)
{
  struct run *r;

  if(((uint64)pa % PGSIZE) != 0 || (char*)pa < kernel_end || (uint64)pa >= PHYSTOP)
    panic("kfree");

  acquire(&kmem.lock);
  uint64 idx = ((uint64)pa - kmem.start) >> PGSHIFT;
  if ((uint64)pa < kmem.start || idx >= kmem.total_pages) {
    release(&kmem.lock);
    panic("kfree: address out of ref_cnt range");
  }
  if (--kmem.ref_cnt[idx] > 0) {
    release(&kmem.lock);
    return;
  }
  release(&kmem.lock);

  memset(pa, 1, PGSIZE);

  r = (struct run*)pa;

  acquire(&kmem.lock);
  r->next = kmem.freelist;
  kmem.freelist = r;
  kmem.npage++;
  release(&kmem.lock);
}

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

  if(r) {
    memset((char*)r, 5, PGSIZE);
    acquire(&kmem.lock);
    uint64 idx = ((uint64)r - kmem.start) >> PGSHIFT;
    if ((uint64)r < kmem.start || idx >= kmem.total_pages)
      panic("kalloc: allocated page out of range");
    kmem.ref_cnt[idx] = 1;
    release(&kmem.lock);
  }
  return (void*)r;
}

void
kaddref(void *pa)
{
  acquire(&kmem.lock);
  uint64 idx = ((uint64)pa - kmem.start) >> PGSHIFT;
  if ((uint64)pa < kmem.start || idx >= kmem.total_pages)
    panic("kaddref: page out of range");
  kmem.ref_cnt[idx]++;
  release(&kmem.lock);
}

uint64
kgetref(void *pa)
{
  uint64 cnt;
  acquire(&kmem.lock);
  uint64 idx = ((uint64)pa - kmem.start) >> PGSHIFT;
  if ((uint64)pa < kmem.start || idx >= kmem.total_pages)
    panic("kgetref: page out of range");
  cnt = kmem.ref_cnt[idx];
  release(&kmem.lock);
  return cnt;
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