#include "include/types.h"
#include "include/param.h"
#include "include/spinlock.h"
#include "include/proc.h"
#include "include/semaphore.h"

struct {
  struct spinlock lock;
  struct semaphore sems[NSEM];
} semtable;

void seminit(void) {
  initlock(&semtable.lock, "semtable");
  for (int i = 0; i < NSEM; i++) {
    semtable.sems[i].used = 0;
    semtable.sems[i].value = 0;
    initlock(&semtable.sems[i].lock, "sem");
  }
}

int sem_create(int init_value) {
  acquire(&semtable.lock);
  for (int i = 0; i < NSEM; i++) {
    if (!semtable.sems[i].used) {
      semtable.sems[i].used = 1;
      semtable.sems[i].value = init_value;
      release(&semtable.lock);
      return i;
    }
  }
  release(&semtable.lock);
  return -1;
}

int sem_destroy(int semid) {
  if (semid < 0 || semid >= NSEM) return -1;
  acquire(&semtable.lock);
  if (!semtable.sems[semid].used) {
    release(&semtable.lock);
    return -1;
  }
  semtable.sems[semid].used = 0;
  semtable.sems[semid].value = 0;
  release(&semtable.lock);

  acquire(&semtable.sems[semid].lock);
  wakeup(&semtable.sems[semid]);
  release(&semtable.sems[semid].lock);
  return 0;
}

int sem_p(int semid) {
  if (semid < 0 || semid >= NSEM) return -1;
  struct semaphore *s = &semtable.sems[semid];
  acquire(&s->lock);
  if (!s->used) { release(&s->lock); return -1; }
  while (s->value <= 0) {
    if (!s->used) { release(&s->lock); return -1; }
    sleep(s, &s->lock);
  }
  s->value--;
  release(&s->lock);
  return 0;
}

int sem_v(int semid) {
  if (semid < 0 || semid >= NSEM) return -1;
  struct semaphore *s = &semtable.sems[semid];
  acquire(&s->lock);
  if (!s->used) { release(&s->lock); return -1; }
  s->value++;
  wakeup(s);
  release(&s->lock);
  return 0;
}