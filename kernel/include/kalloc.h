#ifndef __KALLOC_H
#define __KALLOC_H

#include "types.h"

void*           kalloc(void);
void            kfree(void *);
void            kinit(void);
uint64          freemem_amount(void);
void swap_init(void);
int alloc_global_swap_slot(int pid, uint64 va);
void free_global_swap_slot(int slot);
void swap_out(int slot, void* pa);
void swap_in(int slot, void* pa);
#endif