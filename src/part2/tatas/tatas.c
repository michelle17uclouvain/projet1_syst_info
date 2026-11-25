#include<stdbool.h>
#include <stdio.h>
#include <stdlib.h>

int lock_ttas(mtxt_str *m){
    while(1){
        int value = 1;
            if(m->lock_value == 0){
                __asm__ __volatile__(
            "xchgl %0, %1" : "+m" (m->lock_value), "+r" (value) );
            }
        if(value== 0) return 0;
    }
}

void unlock_ttas(mtxt_str *m){
    m->lock_value = 0;
}