#!/bin/bash

CSV_FILE="./perf/b_part2_tatas.csv"
TOTAL_THREADS=(2 4 8 16 32)
RUNS=5

HEADER="Programme,Threads,Run,Temps_Secondes"
echo "$HEADER" > "$CSV_FILE"
echo "$HEADER"


PROG1="./philosophes_tatas"
if [ -f "$PROG1" ]; then
    for t in "${TOTAL_THREADS[@]}"; do
        for ((r=1; r<=RUNS; r++)); do
            elapsed=$( /usr/bin/time -f "%e" "$PROG1" "$t" 2>&1 > /dev/null )
            LINE="Philosophes_tatas,$t,$r,$elapsed"
            echo "$LINE" >> "$CSV_FILE"
            echo "$LINE"
        done
    done
fi

PROG2="./producer_consumer_tatas"
if [ -f "$PROG2" ]; then
    for t in "${TOTAL_THREADS[@]}"; do
        half=$(( t / 2 ))
        for ((r=1; r<=RUNS; r++)); do
            elapsed=$( /usr/bin/time -f "%e" "$PROG2" "$half" "$half" 2>&1 > /dev/null )
            LINE="Producteurs_Consumers_tatas,$t,$r,$elapsed"
            echo "$LINE" >> "$CSV_FILE"
            echo "$LINE"
        done
    done
fi

PROG3="./reader_writer_tatas"
if [ -f "$PROG3" ]; then
    for t in "${TOTAL_THREADS[@]}"; do
        half=$(( t / 2 ))
        for ((r=1; r<=RUNS; r++)); do
            elapsed=$( /usr/bin/time -f "%e" "$PROG3" "$half" "$half" 2>&1 > /dev/null )
            LINE="Lecteurs_Ecrivains_tatas,$t,$r,$elapsed"
            echo "$LINE" >> "$CSV_FILE"
            echo "$LINE"
        done
    done
fi