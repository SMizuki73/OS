#ifndef __SEMAPHORE_H
#define __SEMAPHORE_H
#include "spinlock.h"

#define NSEM 128

struct semaphore {
  struct spinlock lock;
  int used;
  int value;
};

void seminit(void);
int  sem_create(int init_value);
int  sem_destroy(int semid);
int  sem_p(int semid);
int  sem_v(int semid);
#endif