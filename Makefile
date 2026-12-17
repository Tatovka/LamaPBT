SHELL := /bin/bash

FILES=$(wildcard *.lama)
ALL=$(sort $(FILES:.lama=.o))
LAMAC=lamac
TARGET=Arb_Atributes

all: $(ALL) target

target: $(TARGET).o
	$(LAMAC) -64 -I . $(TARGET).lama


Arb_Atributes.o: GenState.o
Examples.o: Arb_Atributes.o
Tests.o: Examples.o

.PHONY: demo demo-papers
demo: Demo

# demo
Demo: Demo.o
	$(LAMAC) -64 -I . Demo.lama

Demo.o: Examples.o TList.o

# demo-papers
demo-papers: DemoPapers

DemoPapers: DemoPapers.o
	$(LAMAC) -64 -I . DemoPapers.lama

DemoPapers.o: PaperExamples.o
PaperExamples.o: Arb_Atributes.o



%.o: %.lama
	$(LAMAC) -64 -I . -c $<

clean:
	rm -Rf *.s *.o *.i *~

