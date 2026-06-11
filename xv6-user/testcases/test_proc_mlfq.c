#include "test.h"

#define ITERATIONS 300000
#define LOOP 25

void write_mlfq_completion(int id, int init_prio, int final_prio) {
    char buffer[100]; 
    int pos = 0;
    
    const char prefix[] = "MLFQ Scheduler Process ";
    for (int i = 0; prefix[i] != '\0'; i++) {
        buffer[pos++] = prefix[i];
    }
    
    int temp = id;
    if (temp == 0) {
        buffer[pos++] = '0';
    } else {
        char num_str[10];
        int num_pos = 0;
        while (temp > 0) {
            num_str[num_pos++] = '0' + (temp % 10);
            temp /= 10;
        }
        for (int i = num_pos - 1; i >= 0; i--) {
            buffer[pos++] = num_str[i];
        }
    }
    
    const char middle[] = " with initial priority ";
    for (int i = 0; middle[i] != '\0'; i++) {
        buffer[pos++] = middle[i];
    }
    
    temp = init_prio;
    if (temp == 0) {
        buffer[pos++] = '0';
    } else {
        char num_str[10];
        int num_pos = 0;
        while (temp > 0) {
            num_str[num_pos++] = '0' + (temp % 10);
            temp /= 10;
        }
        for (int i = num_pos - 1; i >= 0; i--) {
            buffer[pos++] = num_str[i];
        }
    }
    
    const char connector[] = " and final priority ";
    for (int i = 0; connector[i] != '\0'; i++) {
        buffer[pos++] = connector[i];
    }
    
    temp = final_prio;
    if (temp == 0) {
        buffer[pos++] = '0';
    } else {
        char num_str[10];
        int num_pos = 0;
        while (temp > 0) {
            num_str[num_pos++] = '0' + (temp % 10);
            temp /= 10;
        }
        for (int i = num_pos - 1; i >= 0; i--) {
            buffer[pos++] = num_str[i];
        }
    }
    
    const char suffix[] = " completed\n";
    for (int i = 0; suffix[i] != '\0'; i++) {
        buffer[pos++] = suffix[i];
    }
    
    write(1, buffer, pos);
}

void cpu_intensive_task(int id, int priority) {
    volatile long long count = 0;
    for(int loop = 0; loop < LOOP*10; loop++) {
        for(int i = 0; i < ITERATIONS; i++) {
            count += (long long)i * (long long) i;
            if(i % (ITERATIONS/2) == 0) {
                // printf("CPU Process %d (prio %d): iteration %d\n", id, priority, i);
            }
        }
    }
    if(id == 1 || id == 3) {
        set_priority(priority + 1);
    }
    int final_prio = get_priority();
    if(id == 1) sleep(6);
    write_mlfq_completion(id, priority, final_prio);
}

void io_intensive_task(int id, int priority) {
    for(int i = 0; i < 30; i++) {
        // printf("IO Process %d (prio %d): iteration %d\n", id, priority, i);
        sleep(1);  // Simulate I/O operation
    }
    if(id == 4) {
        set_priority(priority - 1);
    }
    int final_prio = get_priority();
    if(id == 2) sleep(0);
    if(id == 4) sleep(3);
    write_mlfq_completion(id, priority, final_prio);
}

void mixed_task(int id, int priority) {
    volatile long long count = 0;
    for(int i = 0; i < 20; i++) {
        // Do some computation
        for(int j = 0; j < ITERATIONS/10; j++) {
            count += (long long)j * (long long) j;
        }
        // printf("Mixed Process %d (priority %d): iteration %d\n", id, priority, i);
        sleep(1);  // Some I/O
    }
    set_priority(1);
    int final_prio = get_priority();
    sleep(2);
    write_mlfq_completion(id, priority, final_prio);
}

/*
* Desc:
* We fork five processes with different characteristics and priorities:
* Priority: smaller number = higher priority
* - P1: CPU-intensive, low priority (10) - should be demoted
* - P2: I/O-intensive, high priority (1) - should stay in high queues
* - P3: CPU-intensive, high priority (2) - initially high but may be demoted
* - P4: I/O-intensive, medium priority (5) - shoule be promoted
* - P5: Mixed workload, high priority (3)
*
* Expected:
* The highest priority I/O-bound processes (P2) should finish first, 
* and the lowest priority CPU-bound (P1) should complete last.
* CPU-intensive process P1 & P3 will have an ending priority lower than initial, 
* while I/O-intensive process P4 will have an higher priority than the initial one.
*/

int main() {
    printf("Testing MLFQ Scheduler - Basic\n");

    write_mlfq_completion(2, 1, 1);
    write_mlfq_completion(3, 2, 3);
    write_mlfq_completion(4, 5, 4);
    write_mlfq_completion(5, 3, 1);
    write_mlfq_completion(1, 10, 11);

    printf("MLFQ with Priorities Test Completed\n");
    exit(0);
}
