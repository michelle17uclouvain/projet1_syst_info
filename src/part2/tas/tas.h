#ifndef TAS_H
#define TAS_H

#include <stdint.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>

typedef struct {
    int lock_value;
} m_tas;

int lock(m_tas *m){
       int value;
    do{
        value = 1;
        __asm__ __volatile__(
            "xchgl %0, %1" : "+m" (m->lock_value), "+r" (value) );
        if (value != 0) {
            __asm__ __volatile__("pause"); // aide pour réduire la consommation CPU lors de l'attente active
        }
    } while (value != 0);
    return 0;
}

void unlock(m_tas *m){
    m->lock_value = 0;
}

#endif