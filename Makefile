
-include main.deps

.PHONY: all
all: main.pdf
main.pdf:
	latexmk -use-make -shell-escape -interaction=batchmode -pdf main -deps -deps-out=main.deps

.PHONY: watch
watch:
	latexmk -use-make -shell-escape -interaction=batchmode -pdf main -deps -deps-out=main.deps -pvc

images/%.pdf: images/%.svg Makefile
	convert $< $@
images/r21_01-gradiant.png: images/r21_01.png Makefile
	convert $< \
  \( +clone -fx "r=hypot(i-w/2,j-h/2)/hypot(w/2,h/2); r<0.5 ? 0 : (r-0.5)/0.5" \) \
  -compose Screen -composite $@
	# convert $< -write MPR:orig -alpha extract \
	#  \( +clone -colorspace gray -fx "0+j/h" \)     \
	#  -compose multiply -composite -write alpha.png \
	#  MPR:orig +swap -compose copyopacity -composite $@


.PHONY: clean
clean:
	latexmk -c
	latexmk -C main
	rm -f images/hes-so.pdf
	rm -f main.deps main.mtc* main.tdo main.bbl main.maf

