#ifdef
#define TAS_H

#include <stdint.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

typedef struct {
    int lock_value;
} mtxt_str;

int lock(mtxt_str *m){
       int value;
    do{
        value = 1;
        __asm__ __volatile__(
            "xchgl %0, %1" : "+m" (m->lock_value), "+r" (value) );
    } while (value != 0);
    return 0;
}

void unlock(mtxt_str *m){
    m->lock_value = 0
}

#endif