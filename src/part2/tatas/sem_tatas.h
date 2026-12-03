#ifndef SEM_TATAS_H
#define SEM_TATAS_H

#include "tatas.h"

typedef struct{
    int value;
    m_tatas lock;
} sem_tatas;

void init_tatas(sem_tatas *s, int init_value){
    s->value = init_value;
    s->lock.lock_value = 0;
}

void sem_wait_tatas(sem_tatas *s){
    while(1){
        lock_tatas(&s->lock);
        if(s->value > 0){
            s->value--;
            unlock_tatas(&s->lock);
            return;
        }
        unlock_tatas(&s->lock);
    }
}

void sem_post_tatas(sem_tatas *s){
    lock_tatas(&s->lock);
    s->value++;
    unlock_tatas(&s->lock);
}
#endif