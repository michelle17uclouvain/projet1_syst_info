import os
import pandas as pd
import matplotlib.pyplot as plt

# S'assurer que le dossier des images existe
os.makedirs("img", exist_ok=True)

# Chemins vers les fichiers CSV (ajustez si vos noms diffèrent)
CSV_POSIX = "./perf/b_part1.csv"       # ou votre fichier CSV pour la Partie 1 (POSIX)
CSV_TAS = "./perf/b_part2_tas.csv"             # Partie 2 - TAS
CSV_TATAS = "./perf/b_part2_tatas.csv"     # Partie 2 - TATAS
CSV_COMPARE = "./perf/b_compare_lock.csv" # Comparatif brut des verrous

def plot_problem(problem_name_posix, problem_name_tas, problem_name_tatas, title, filename):
    plt.figure(figsize=(8, 5))
    
    # 1. Courbe POSIX (si le fichier existe)
    if os.path.exists(CSV_POSIX):
        df_posix = pd.read_csv(CSV_POSIX)
        df_p = df_posix[df_posix['Programme'].str.contains(problem_name_posix, case=False, na=False)]
        if not df_p.empty:
            # Moyenne par nombre de threads si plusieurs runs
            df_grouped = df_p.groupby('Threads')['Temps_Secondes'].mean().reset_index()
            plt.plot(df_grouped['Threads'], df_grouped['Temps_Secondes'], marker='o', label='POSIX (Mutex)', color='blue')

    # 2. Courbe TAS
    if os.path.exists(CSV_TAS):
        df_tas = pd.read_csv(CSV_TAS)
        df_t = df_tas[df_tas['Programme'].str.contains(problem_name_tas, case=False, na=False)]
        if not df_t.empty:
            df_grouped = df_t.groupby('Threads')['Temps_Secondes'].mean().reset_index()
            plt.plot(df_grouped['Threads'], df_grouped['Temps_Secondes'], marker='s', label='TAS', color='red')

    # 3. Courbe TATAS
    if os.path.exists(CSV_TATAS):
        df_tatas = pd.read_csv(CSV_TATAS)
        df_tt = df_tatas[df_tatas['Programme'].str.contains(problem_name_tatas, case=False, na=False)]
        if not df_tt.empty:
            df_grouped = df_tt.groupby('Threads')['Temps_Secondes'].mean().reset_index()
            plt.plot(df_grouped['Threads'], df_grouped['Temps_Secondes'], marker='^', label='TATAS', color='green')

    plt.title(title)
    plt.xlabel("Nombre de Threads")
    plt.ylabel("Temps d'exécution (secondes)")
    plt.grid(True, linestyle='--', alpha=0.6)
    plt.legend()
    plt.savefig(f"img/{filename}")
    plt.close()
    print(f"Graphique généré : img/{filename}")

def plot_compare_locks():
    if not os.path.exists(CSV_COMPARE):
        print(f"Fichier {CSV_COMPARE} introuvable, graphique sauté.")
        return

    df = pd.read_csv(CSV_COMPARE)
    plt.figure(figsize=(8, 5))

    # Séparation TAS vs TATAS dans compare_locks
    for lock_type, marker, color in [('TAS', 'o', 'red'), ('TATAS', '^', 'green')]:
        df_sub = df[df['Programme'].str.contains(lock_type, case=False, na=False)]
        if not df_sub.empty:
            df_grouped = df_sub.groupby('Threads')['Temps_Secondes'].mean().reset_index()
            plt.plot(df_grouped['Threads'], df_grouped['Temps_Secondes'], marker=marker, label=lock_type, color=color)

    plt.title("Comparaison brute des verrous : TAS vs TATAS")
    plt.xlabel("Nombre de Threads")
    plt.ylabel("Temps d'exécution (secondes)")
    plt.grid(True, linestyle='--', alpha=0.6)
    plt.legend()
    plt.savefig("img/comparaison_tas_tatas.png")
    plt.close()
    print("Graphique généré : img/comparaison_tas_tatas.png")

if __name__ == "__main__":
    # 1. Graphique Philosophes (POSIX vs TAS vs TATAS)
    plot_problem("Philosophes", "Philosophes_tas", "Philosophes_tatas", 
                 "Performance - Problème des Philosophes", "philosophes_compare.png")

    # 2. Graphique Producteurs-Consommateurs
    plot_problem("Producteurs_Consumers", "Producteurs_Consumers_tas", "Producteurs_Consumers_tatas", 
                 "Performance - Producteurs / Consommateurs", "producer_consumer_compare.png")

    # 3. Graphique Lecteurs-Écrivains
    plot_problem("Lecteurs_Ecrivains", "Lecteurs_Ecrivains_tas", "Lecteurs_Ecrivains_tatas", 
                 "Performance - Lecteurs / Écrivains", "reader_writer_compare.png")

    # 4. Graphique global TAS vs TATAS (Compare Lock)
    plot_compare_locks()