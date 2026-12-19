SHELL := /bin/bash

FILES=$(wildcard *.lama)
ALL=$(sort $(FILES:.lama=.o))
LAMAC=lamac
TARGET=Run

all: $(ALL) target

target: $(TARGET).o Utils.o Recursive.o GenState.o Run.o
	$(LAMAC) -I . $(TARGET).lama


Sequence.o: Utils.o
Recursive.o: Sequence.o
Run.o: Recursive.o

%.o: %.lama
	$(LAMAC) -I . -c $<

clean:
	rm -Rf *.s *.o *.i *~

