CC = gcc
CFLAGS = -Wall -Wextra -O0 -pthread
LDFLAGS = -lpthread
VPATH = src/part1

EXECS_PART1 = philosophes producer_consumer reader_writer
EXECS_PART2 = compare_lock

all: $(EXECS_PART1) $(EXECS_PART2)

# p1
philosophes: src/part1/philosophes.c
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

producer_consumer: src/part1/producer_consumer.c
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

reader_writer: src/part1/reader_writer.c
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

# p2
compare_lock: src/part2/compare_lock.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2 $(LDFLAGS)

%: %.c
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

test: all
	find . -name "*.sh" -exec chmod +x {} +
	./experiments.sh
	python3 graphes/generate_plot.py

clean:
	rm -f $(EXECS) *.csv img/*.png graphes/*.png