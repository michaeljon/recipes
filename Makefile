# Build the cookbook with latexmk + lualatex (fontspec rules out pdflatex).
#
#   make            build miller-cooks.pdf
#   make watch      rebuild continuously on save (latexmk -pvc)
#   make clean      remove intermediates, keep the PDF
#   make distclean  remove intermediates and the PDF

DOC      := miller-cooks
PDF      := $(DOC).pdf

LATEXMK  := latexmk
LMKFLAGS := -lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1

# latexmk does its own dependency tracking (.fdb_latexmk), so the target is phony and make
# always defers to it; a no-op build costs a fraction of a second.
.PHONY: all watch clean distclean

all:
	$(LATEXMK) $(LMKFLAGS) $(DOC).tex

watch:
	$(LATEXMK) $(LMKFLAGS) -pvc -view=none $(DOC).tex

# latexmk -c handles the root-level files it knows about; the rm picks up the \include'd
# chapter .aux files and the imakeidx / synctex leftovers.
clean:
	$(LATEXMK) -c $(DOC).tex
	rm -f *.aux chapters/*.aux chapters/*/*.aux $(DOC).idx $(DOC).ind $(DOC).ilg $(DOC).synctex.gz

distclean: clean
	$(LATEXMK) -C $(DOC).tex
	rm -f $(PDF)
