BigBoyComputer: ops.o funcs.o main_computer.o
	gcc -g $^ -o $@

test_file: ops.o funcs.o test.o
	gcc -g $^ -o $@

main_computer.o: main_computer.c ops.h funcs.h
	gcc -c $< -o $@

ops.o: ops.c ops.h
	gcc -c $< -o $@

funcs.o: funcs.c funcs.h
	gcc -c $< -o $@

test.o: test.c
	gcc -c $< -o $@

.PHONY: clean

clean:
	rm BigBoyComputer test_file ops.o funcs.o main_computer.o test.o

.PHONY: test

test: test_file
	./test_file
