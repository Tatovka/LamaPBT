SHELL := /bin/bash

FILES=$(wildcard *.lama)
ALL=$(sort $(FILES:.lama=.o))
LAMAC=lamac
TARGET=ARB2

all: $(ALL) target

target: $(TARGET).o
	$(LAMAC) -I . $(TARGET).lama


Sequence.o: Utils.o
ARB2.o: Sequence.o

%.o: %.lama
	$(LAMAC) -I . -c $<

clean:
	rm -Rf *.s *.o *.i *~

