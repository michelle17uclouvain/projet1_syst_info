#!/bin/bash

# Création du dossier de stockage des résultats
mkdir -p ./perf_csv_compare

CSV_FILE="../perf_csv_compare/mesure_compare_locks.csv"
THREADS=(1 2 4 8 16 32)
RUNS=5

HEADER="Algorithme,Threads,Run,Temps_Secondes"
echo "$HEADER" > "$CSV_FILE"
echo "$HEADER"

PROG="./compare_lock"

if [ ! -f "$PROG" ]; then
    echo "Erreur : l'exécutable $PROG est introuvable. Veuillez lancer 'make' au préalable."
    exit 1
fi

# Benchmark du verrou TAS 
echo "=== Lancement des benchmarks TAS ==="
for t in "${THREADS[@]}"; do
    for ((r=1; r<=RUNS; r++)); do
        elapsed=$( /usr/bin/time -f "%e" "$PROG" "$t" 1 2>&1 > /dev/null )
        LINE="TAS,$t,$r,$elapsed"
        echo "$LINE" >> "$CSV_FILE"
        echo "$LINE"
    done
done

# Benchmark du verrou TTAS 
echo "=== Lancement des benchmarks TTAS ==="
for t in "${THREADS[@]}"; do
    for ((r=1; r<=RUNS; r++)); do
        elapsed=$( /usr/bin/time -f "%e" "$PROG" "$t" 2 2>&1 > /dev/null )
        LINE="TTAS,$t,$r,$elapsed"
        echo "$LINE" >> "$CSV_FILE"
        echo "$LINE"
    done
done

echo "Benchmark comparatif terminé avec succès ! Fichier généré : $CSV_FILE"