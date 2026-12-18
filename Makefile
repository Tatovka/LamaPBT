SHELL := /bin/bash

FILES=$(wildcard *.lama)
ALL=$(sort $(FILES:.lama=.o))
LAMAC=lamac
TARGET=Recursive

all: $(ALL) target

target: $(TARGET).o Utils.o Recursive.o GenState.o
	$(LAMAC) -I . $(TARGET).lama


Sequence.o: Utils.o
Recursive.o: Sequence.o

%.o: %.lama
	$(LAMAC) -I . -c $<

clean:
	rm -Rf *.s *.o *.i *~

