#!/bin/bash
CSV_FILE="./perf/b_compare_locks.csv"
THREADS=(1 2 4 8 16 32)
RUNS=5

HEADER="Programme,Threads,Run,Temps_Secondes"
echo "$HEADER" > "$CSV_FILE"
echo "$HEADER"

PROG="./compare_lock"

# Benchmark TAS 
for t in "${THREADS[@]}"; do
    for ((r=1; r<=RUNS; r++)); do
        exe=$( /usr/bin/time -f "%e" "$PROG" "$t" 1 2>&1 > /dev/null )
        line="TAS,$t,$r,$exe"
        echo "$line" >> "$CSV_FILE"
        echo "$line"
    done
done

# Benchmark TATAS 
for t in "${THREADS[@]}"; do
    for ((r=1; r<=RUNS; r++)); do
        exe=$( /usr/bin/time -f "%e" "$PROG" "$t" 2 2>&1 > /dev/null )
        line="TATAS,$t,$r,$exe"
        echo "$line" >> "$CSV_FILE"
        echo "$line"
    done
done

echo "Benchmark compare_lock terminé."