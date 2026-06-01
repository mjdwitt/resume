.PHONY: all pdf svg clean

all: pdf

pdf:
	xelatex cv_3.tex
	xelatex cv_3.tex

svg:
	xelatex -no-pdf cv_3.tex
	dvisvgm --font-format=woff2 --bbox=a4 cv_3.xdv -o resume.svg

clean:
	rm -f cv_3.aux cv_3.log cv_3.out cv_3.xdv resume.svg
