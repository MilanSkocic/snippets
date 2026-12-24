FF=gfortran
FFLAGS=-c -Wall -Wextra -pedantic
CFLAGS=-c -Wall -Wextra -pedantic
LDFLAGS=


NWSRC=src/core.nw
FSRC=src/core.f90 
FOBJ=$(patsubst src/%.f90, build/%.o, $(FSRC))

EXE=build/fmain


all: dirs $(EXE) doc

.PHONY: dirs
dirs:
	mkdir -p build

$(EXE): $(FOBJ)
	$(FF) $(LDFLAGS) $^ -o $@

build/%.o: src/%.f90
	$(FF) $(FFLAGS) $< -o $@

src/core.f90: src/core.nw
	notangle -Rcore.f90 $< > $@

build/core.1: src/core.nw
	notangle -Rcore.1 $< > $@

doc: build/core.tex build/core.html build/core.1
	pdflatex -output-directory=./build -synctex=1 $<

build/core.tex: src/core.nw
	noweave -delay -index $< > $@

build/core.html: src/core.nw
	noweave -index -html $< > $@

clean:
	rm -rfv build/*
