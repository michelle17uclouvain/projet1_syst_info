#ifndef SEM_TAS_H
#define SEM_TAS_H

#include "tas.h"

typedef struct{
    int value;
    m_tas lock;
} sem_tas;

void init_tas(sem_tas *s, int init_value){
    s->value = init_value;
    s->lock.lock_value = 0;
}

void sem_wait_tas(sem_tas *s){
    while(1){
        lock(&s->lock);
        if(s->value > 0){
            s->value--;
            unlock(&s->lock);
            return;
        }
        unlock(&s->lock);
    }
}

void sem_post_tas(sem_tas *s){
    lock(&s->lock);
    s->value++;
    unlock(&s->lock);
}
#endif