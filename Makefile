CC = gcc
CFLAGS = -Wall -Wextra -O0 -pthread
LDFLAGS = -lpthread
VPATH = src/part1

EXECS_PART1 = philosophes producer_consumer reader_writer
EXECS_PART2 = compare_lock \
              philosophes_tas producer_consumer_tas reader_writer_tas \
              philosophes_tatas producer_consumer_tatas reader_writer_tatas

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

#p2 tas 
philosophes_tas: src/part2/tas/philosophes_tas.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2/tas $(LDFLAGS)

producer_consumer_tas: src/part2/tas/producer_consumer_tas.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2/tas -Isrc/part2 $(LDFLAGS)

reader_writer_tas: src/part2/tas/reader_writer_tas.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2/tas -Isrc/part2 $(LDFLAGS)
#p2 tatas
philosophes_tatas: src/part2/tatas/philosophes_tatas.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2/tatas $(LDFLAGS)

producer_consumer_tatas: src/part2/tatas/producer_consumer_tatas.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2/tatas -Isrc/part2 $(LDFLAGS)

reader_writer_tatas: src/part2/tatas/reader_writer_tatas.c
	$(CC) $(CFLAGS) $< -o $@ -Isrc/part2/tatas -Isrc/part2 $(LDFLAGS)

%: %.c
	$(CC) $(CFLAGS) $< -o $@ $(LDFLAGS)

test: all
	find . -name "*.sh" -exec chmod +x {} +
	./experiments.sh
	python3 graphes/generate_plot.py

clean:
	rm -f $(EXECS_PART1) $(EXECS_PART2) perf/*.csv img/*.png graphes/*.png 
	
