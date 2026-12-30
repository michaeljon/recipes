# Build the cookbook with latexmk + lualatex (fontspec rules out pdflatex).
#
#   make            build the book and publish it to dist/miller-cooks.pdf
#   make watch      rebuild (and republish) continuously on save (latexmk -pvc)
#   make clean      remove intermediates, keep the PDFs
#   make distclean  remove intermediates and the working PDF; dist/ is left alone
#   make hooks      turn on the pre-commit hook that rebuilds the PDF (once per clone)
#
# latexmk builds in place, next to the sources, so synctex and the editor keep working.
# dist/miller-cooks.pdf is the copy that gets committed and that the readme links to.

DOC      := miller-cooks
PDF      := $(DOC).pdf
DIST     := dist
DISTPDF  := $(DIST)/$(PDF)

LATEXMK  := latexmk
LMKFLAGS := -lualatex -interaction=nonstopmode -halt-on-error -file-line-error -synctex=1

# A broken cross-reference is only a warning to LaTeX, so build checks the log itself, every
# time (latexmk's own -Werror only fires on the run that compiles, not on a later no-op run).
#
# latexmk does its own dependency tracking (.fdb_latexmk), so the build is phony and make
# always defers to it; a no-op build costs a fraction of a second and leaves the PDF alone,
# which in turn leaves dist/ alone.
.PHONY: all build watch clean distclean hooks

all: build
	@$(MAKE) --no-print-directory $(DISTPDF)

build:
	$(LATEXMK) $(LMKFLAGS) $(DOC).tex
	@if grep -qE 'LaTeX Warning: There were (undefined references|multiply-defined labels)' $(DOC).log; then \
		echo; \
		echo "error: the book has broken cross-references (they print as ?? in the PDF):"; \
		grep -A1 -E "LaTeX Warning: (Reference|Label) \`" $(DOC).log | grep -v '^--$$' | sed 's/^/  /'; \
		echo "error: not publishing to $(DIST)/"; \
		exit 1; \
	fi

$(DISTPDF): $(PDF)
	mkdir -p $(DIST)
	cp $(PDF) $(DISTPDF)

watch:
	mkdir -p $(DIST)
	$(LATEXMK) $(LMKFLAGS) -pvc -view=none -e '$$success_cmd = q(cp $(PDF) $(DISTPDF));' $(DOC).tex

# latexmk -c handles the root-level files it knows about; the rm picks up the \include'd
# chapter .aux files and the imakeidx / synctex leftovers.
clean:
	$(LATEXMK) -c $(DOC).tex
	rm -f *.aux chapters/*.aux chapters/*/*.aux $(DOC).idx $(DOC).ind $(DOC).ilg $(DOC).synctex.gz

distclean: clean
	$(LATEXMK) -C $(DOC).tex
	rm -f $(PDF)

# Git doesn't version .git/hooks, so the hook lives in .githooks/ and each clone opts in.
hooks:
	git config core.hooksPath .githooks
