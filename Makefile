CC = gcc
CFLAGS = -Wall -Wextra -O0 -pthread
LDFLAGS = -lpthread
VPATH = src/part1
EXECS = philosophes producer_consumer reader_writer

all: $(EXECS)

# Règle générique pour compiler chaque fichier .c en exécutable
%: %.c
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

# Lance la compilation, puis le script de mesure, puis le script de graphique
test: all
	chmod +x ./experiments.sh
	./experiments.sh
	python3 graphes/generate_plot.py

clean:
	rm -f $(EXECS) *.csv img/*.png graphes/*.png