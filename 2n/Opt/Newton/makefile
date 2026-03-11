all: newton

newton: direc main.o newton.o func.o
	gcc ./bin/main.o ./bin/newton.o ./bin/func.o  -lm -lgsl -lgslcblas -o ./newton

direc:
	mkdir -p ./bin

main.o: main.c
	gcc -c main.c -Wall -o ./bin/main.o
newton.o: newton.c
	gcc -c newton.c -Wall  -o ./bin/newton.o
func.o: func.c
	gcc -c func.c -Wall  -o ./bin/func.o

clean: 
	rm newton
	rm -r ./bin
