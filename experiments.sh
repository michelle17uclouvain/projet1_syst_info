#!/bin/bash

CSV_FILE="resultats.csv"
TOTAL_THREADS=(2 4 8 16 32)
RUNS=5

HEADER="Programme,Threads_Totaux,Run,Temps_Secondes"
echo "$HEADER" > "$CSV_FILE"
echo "$HEADER"


PROG1="./philosophes"
if [ -f "$PROG1" ]; then
    for t in "${TOTAL_THREADS[@]}"; do
        for ((r=1; r<=RUNS; r++)); do
            elapsed=$( /usr/bin/time -f "%e" "$PROG1" "$t" 2>&1 > /dev/null )
            LINE="Philosophes,$t,$r,$elapsed"
            echo "$LINE" >> "$CSV_FILE"
            echo "$LINE"
        done
    done
fi

PROG2="./producer_consumer"
if [ -f "$PROG2" ]; then
    for t in "${TOTAL_THREADS[@]}"; do
        half=$(( t / 2 ))
        for ((r=1; r<=RUNS; r++)); do
            elapsed=$( /usr/bin/time -f "%e" "$PROG2" "$half" "$half" 2>&1 > /dev/null )
            LINE="Producteurs_Consumers,$t,$r,$elapsed"
            echo "$LINE" >> "$CSV_FILE"
            echo "$LINE"
        done
    done
fi

PROG3="./reader_writer"
if [ -f "$PROG3" ]; then
    for t in "${TOTAL_THREADS[@]}"; do
        half=$(( t / 2 ))
        for ((r=1; r<=RUNS; r++)); do
            elapsed=$( /usr/bin/time -f "%e" "$PROG3" "$half" "$half" 2>&1 > /dev/null )
            LINE="Lecteurs_Ecrivains,$t,$r,$elapsed"
            echo "$LINE" >> "$CSV_FILE"
            echo "$LINE"
        done
    done
fi