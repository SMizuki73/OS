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
#include "include/memlayout.h"

void freerange(void *pa_start, void *pa_end);

extern char kernel_end[]; // first address after kernel.

struct run {
  struct run *next;
};

static int refcount[PHYSTOP / PGSIZE];
static struct spinlock ref_lock;


struct {
  struct spinlock lock;
  struct run *freelist;
  uint64 npage;
  uint64 total_pages;
} kmem;

void ref_init(void);

void
kinit()
{
  initlock(&kmem.lock, "kmem");
  kmem.freelist = 0;
  kmem.npage = 0;
  uint64 start = (uint64)PGROUNDUP((uint64)kernel_end);
  kmem.total_pages = (PHYSTOP - start) / PGSIZE;
  ref_init();   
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

  // 减少引用计数，如果仍大于0则返回
  if(decref((uint64)pa) == 0) {
    // 引用计数已降为0，真正释放物理页
    memset(pa, 1, PGSIZE);
    r = (struct run*)pa;
    acquire(&kmem.lock);
    r->next = kmem.freelist;
    kmem.freelist = r;
    kmem.npage++;
    release(&kmem.lock);
  }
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

  if(r) {
    memset((char*)r, 5, PGSIZE);
    // 设置引用计数为 1
    int idx = (uint64)r / PGSIZE;
    acquire(&ref_lock);
    refcount[idx] = 1;
    release(&ref_lock);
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



void
ref_init(void)
{
  initlock(&ref_lock, "refcount");
  // 初始化所有引用计数为0
  for (int i = 0; i < PHYSTOP / PGSIZE; i++)
    refcount[i] = 0;
}

// 增加物理页的引用计数
void
incref(uint64 pa)
{
  int idx = pa / PGSIZE;
  acquire(&ref_lock);
  refcount[idx]++;
  release(&ref_lock);
}

// 减少物理页的引用计数，若变为0则真正释放页面
int
decref(uint64 pa)
{
  int idx = pa / PGSIZE;
  int newref = 0;
  acquire(&ref_lock);
  if (refcount[idx] > 0) {
    refcount[idx]--;
    newref = refcount[idx];
  }
  release(&ref_lock);
  return newref;   // 返回减少后的引用计数（可能是 0 或正数）
}

// 获取物理页的引用计数
int
getref(uint64 pa)
{
  int idx = pa / PGSIZE;
  int r;
  acquire(&ref_lock);
  r = refcount[idx];
  release(&ref_lock);
  return r;
}