#include <pthread.h>
#include <semaphore.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

#include "tatas.h"
#include "sem_tatas.h"

m_tatas mutex_current_readers = {0};
m_tatas mutex_current_writers = {0};
m_tatas z = {0};  // only one waiting reader

sem_tatas wsem;        // exclusive access to the ressource (init at 1)
sem_tatas rsem;        // to block readers (init at 1)
volatile size_t current_readers = 0;
volatile size_t current_writers = 0;

int total_writes ;
int total_reads ;



void* reader(void* arg) {
    (void)arg;
    for (int i = 0; i < total_reads; i++) {
        lock_tatas(&z);
        // only one reader waiting on rsem
        sem_wait_tatas(&rsem);
        {
            lock_tatas(&mutex_current_readers);
            current_readers++;
            if (current_readers == 1) {
                sem_wait_tatas(&wsem);
            }
            unlock_tatas(&mutex_current_readers);
        }
        sem_post_tatas(&rsem);  // free next reader/writer
        unlock_tatas(&z);

        // read ressource...
        for (int i=0; i<10000; i++);

        lock_tatas(&mutex_current_readers);
        current_readers--;
        if (current_readers == 0) {
            sem_post_tatas(&wsem);  // last reader
        }
        unlock_tatas(&mutex_current_readers);
       
    }
    return (NULL);
}

void* writer(void* arg){
    (void)arg;
    for (int i = 0; i < total_writes; i++) {
        lock_tatas(&mutex_current_writers);
        // critical section - current_writers
        current_writers++;
        if (current_writers == 1) {
            sem_wait_tatas(&rsem);
        }
        unlock_tatas(&mutex_current_writers);
        sem_wait_tatas(&wsem);
        // critical section, only one writer at a time
        // write ressource...
        for (int i=0; i<10000; i++);

        sem_post_tatas(&wsem);
        lock_tatas(&mutex_current_writers);
        // critical section - current_writers
        current_writers--;
        if (current_writers == 0) {
            sem_post_tatas(&rsem);  // last writer
        }
        unlock_tatas(&mutex_current_writers);
        
    }
    return (NULL);
}

int main(int argc, char *argv[])
{
    // test du nbre d'arg
    if (argc != 3) {
        printf("Utilisation : %s <nb_lecteurs> <nb_ecrivains>\n", argv[0]);
        return 1;
    }
    int nbr_r = atoi(argv[1]);
    int nbr_w = atoi(argv[2]);

    total_writes = 6400 / nbr_w;
    total_reads = 25400 / nbr_r;

    // Allocation dynamique des tableaux de threads en fonction des arguments
    pthread_t *readers = malloc(nbr_r * sizeof(pthread_t));
    pthread_t *writers = malloc(nbr_w * sizeof(pthread_t));

    
    init_tatas(&rsem, 1);
    init_tatas(&wsem, 1);

    for (int i = 0; i < nbr_r; i++)
        pthread_create(&readers[i], NULL, reader, NULL);
    for (int i = 0; i < nbr_w; i++)
        pthread_create(&writers[i], NULL, writer, NULL);

    for (int i = 0; i < nbr_r; i++)
        pthread_join(readers[i], NULL);
    for (int i = 0; i < nbr_w; i++)
        pthread_join(writers[i], NULL);


    // Libération de la mémoire allouée dynamiquement
    free(readers);
    free(writers);

    return 0;
}