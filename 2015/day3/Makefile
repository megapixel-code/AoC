all: out/ out/main
	out/main

out/main: main.pas
	fpc $< -o$@

out/:
	mkdir -p $@
