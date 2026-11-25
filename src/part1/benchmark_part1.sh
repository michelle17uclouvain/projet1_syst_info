#!/bin/bash

CSV_FILE="resultats.csv"
TOTAL_THREADS=(2 4 8 16 32)
RUNS=5

# Titres des colonnes (écrase l'ancien CSV s'il existe)
echo "Programme,Threads_Totaux,Run,Temps_Secondes" > "$CSV_FILE"

PROG1="./philosophes"
if [ -f "$PROG1" ]; then
    echo "Benchmark de $PROG1..."
    for t in "${TOTAL_THREADS[@]}"; do
        for ((r=1; r<=RUNS; r++)); do
            echo -n "Philosophes,$t,$r," >> "$CSV_FILE"
            /usr/bin/time -f "%e" -o "$CSV_FILE" -a "$PROG1" "$t" > /dev/null
        done
    done
fi

PROG2="./producer_consumer"
if [ -f "$PROG2" ]; then
    echo "Benchmark de $PROG2..."
    for t in "${TOTAL_THREADS[@]}"; do
        half=$(( t / 2 ))
        for ((r=1; r<=RUNS; r++)); do
            echo -n "Producteurs_Consumers,$t,$r," >> "$CSV_FILE"
            # Adaptez les arguments si producer_consumer attend autre chose que half half
            /usr/bin/time -f "%e" -o "$CSV_FILE" -a "$PROG2" "$half" "$half" > /dev/null
        done
    done
fi

PROG3="./reader_writer"
if [ -f "$PROG3" ]; then
    echo "Benchmark de $PROG3..."
    for t in "${TOTAL_THREADS[@]}"; do
        half=$(( t / 2 ))
        for ((r=1; r<=RUNS; r++)); do
            echo -n "Lecteurs_Ecrivains,$t,$r," >> "$CSV_FILE"
            /usr/bin/time -f "%e" -o "$CSV_FILE" -a "$PROG3" "$half" "$half" > /dev/null
        done
    done
fi

echo "Mesures terminées et sauvegardées dans $CSV_FILE."