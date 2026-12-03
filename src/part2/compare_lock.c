#include <stdio.h>
#include <stdlib.h>
#include <pthread.h>
#include "tas/tas.h"
#include "tatas/tatas.h"

int nb_sec_crit;
m_tas mtx = {0};  
m_tatas ta_mtx = {0};       

void *test_tas(void *arg) {
    (void)arg;
    for(int i = 0; i < nb_sec_crit; i++){
        lock(&mtx);
        for(int j = 0; j < 10000; j++);
        unlock(&mtx);
    }
    return NULL;
}

void *test_tatas(void *arg) {
    (void)arg;
    for(int i = 0; i < nb_sec_crit; i++){
        lock_tatas(&ta_mtx);
        for(int j = 0; j < 10000; j++);
        unlock_tatas(&ta_mtx);
    }
    return NULL;
}

int main(int argc, char *argv[]) {
    if(argc < 3){
        printf("Utilisation : %s <nb_threads> <type_verrou (1=TAS, 2=TTAS)>\n", argv[0]);
        exit(1);
    }

    int N = atoi(argv[1]);
    int lock_type = atoi(argv[2]);
    
    // nombre de sections critiques par thread
    nb_sec_crit = 32768 / N;

    pthread_t *tbl = malloc(N * sizeof(pthread_t));
    if (!tbl) {
        perror("Erreur d'allocation mémoire");
        exit(1);
    }

    // Lancement des threads selon le type choisi
    if (lock_type == 1) {
        for(int i = 0; i < N; i++){
            pthread_create(&tbl[i], NULL, test_tas, NULL);
        }
    } else if (lock_type == 2) {
        for(int i = 0; i < N; i++){
            pthread_create(&tbl[i], NULL, test_tatas, NULL);
        }
    } else {
        printf("Type invalide (1=TAS, 2=TTAS)\n");
        free(tbl);
        exit(1);
    }

    // Attente de la fin de tous les threads
    for(int i = 0; i < N; i++){
        pthread_join(tbl[i], NULL);
    }

    free(tbl);
    return 0;
}