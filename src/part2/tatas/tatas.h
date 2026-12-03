#ifndef TATAS_H
#define TATAS_H

#include <stdint.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

typedef struct {
    int lock_value;
} m_tatas;

int lock_tatas(m_tatas *m){
    while(1){
        int value = 1;
            if(m->lock_value == 0){
                __asm__ __volatile__(
            "xchgl %0, %1" : "+m" (m->lock_value), "+r" (value) );
            }
        if(value== 0) return 0;
    }
}

void unlock_tatas(m_tatas *m){
    m->lock_value = 0;
}


#endif