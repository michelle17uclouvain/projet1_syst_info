#!/bin/bash

# Arrêter le script dès qu'une erreur survient
set -e

echo "=================================================="
echo "       LANCEMENT DE TOUS LES BENCHMARKS           "
echo "=================================================="

# 1. Benchmarks de la Partie 1 (Primitives POSIX)
if [ -f "./src/part1/benchmark_part1.sh" ]; then
    echo "[1/4] Exécution des benchmarks de la Partie 1..."
    bash ./src/part1/benchmark_part1.sh
else
    echo "[Attention] Script benchmark_part1.sh introuvable dans src/part1/"
fi

# 2. Benchmarks comparatifs des verrous (Tâches 2.2 & 2.3 - TAS vs TTAS)
if [ -f "./src/benchmark_compare_lock.sh" ]; then
    echo "[2/4] Exécution du benchmark comparatif (compare_lock)..."
    bash ./benchmark_compare_lock.sh
elif [ -f "./src/part2/benchmark_compare_lock.sh" ]; then
    echo "[2/4] Exécution du benchmark comparatif (compare_lock)..."
    bash ./src/part2/benchmark_compare_lock.sh
else
    echo "[Info] Aucun script benchmark_compare_lock.sh trouvé (ou géré ailleurs)."
fi

# 3. Benchmarks TAS (Partie 2.5 - Programmes adaptés avec TAS)
if [ -f "./src/part2/tas/benchmark_tas.sh" ]; then
    echo "[3/4] Exécution des benchmarks TAS..."
    bash ./src/part2/tas/benchmark_tas.sh
else
    echo "[Attention] Script benchmark_tas.sh introuvable dans src/part2/tas/"
fi

# 4. Benchmarks TTAS (Partie 2.5 - Programmes adaptés avec TTAS)
if [ -f "./src/part2/tatas/benchmark_tatas.sh" ]; then
    echo "[4/4] Exécution des benchmarks TTAS..."
    bash ./src/part2/tatas/benchmark_tatas.sh
else
    echo "[Attention] Script benchmark_tatas.sh introuvable dans src/part2/tatas/"
fi

echo "=================================================="
echo "    TOUS LES BENCHMARKS SONT TERMINÉS AVEC SUCCÈS !"
echo "=================================================="