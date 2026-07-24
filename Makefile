# Build the report. Requires latexmk + texlive (booktabs, longtable).
MAIN = main
ARXIVDIR = build-arxiv

# Delete every internal note before submission: whole \begin{internal}...
# \end{internal} blocks, inline \inote{...}, and author \note{name}{comment} (one level of nested braces).
# arXiv ships the source, so this removes the notes from the .tex, not just the PDF.
STRIP = perl -0777 -pe 's/^[ \t]*\\begin\{internal\}.*?\\end\{internal\}[ \t]*\r?\n?//gms; s/\\inote\{(?:[^{}]|\{[^{}]*\})*\}//g; s/\\note\{(?:[^{}]|\{[^{}]*\})*\}\{(?:[^{}]|\{[^{}]*\})*\}//g'

.PHONY: all clean distclean watch arxiv

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex $(wildcard sections/*.tex) $(wildcard styles/*.sty) refs.bib
	latexmk -pdf -interaction=nonstopmode -halt-on-error $(MAIN).tex

watch:
	latexmk -pdf -pvc -interaction=nonstopmode $(MAIN).tex

# arXiv-clean build: strip internal notes from a COPY of the source, then build.
# The tarball to upload is $(ARXIVDIR)/ (minus the build artifacts).
arxiv:
	rm -rf $(ARXIVDIR)
	mkdir -p $(ARXIVDIR)/sections $(ARXIVDIR)/styles
	cp styles/*.sty $(ARXIVDIR)/styles/
	cp *.bst refs.bib $(ARXIVDIR)/
	$(STRIP) $(MAIN).tex > $(ARXIVDIR)/$(MAIN).tex
	for f in sections/*.tex; do $(STRIP) $$f > $(ARXIVDIR)/$$f; done
	cd $(ARXIVDIR) && latexmk -pdf -interaction=nonstopmode -halt-on-error $(MAIN).tex
	@echo "arXiv-clean source + PDF in $(ARXIVDIR)/ (verify no 'internal' remains)."

clean:
	latexmk -c $(MAIN).tex

distclean:
	latexmk -C $(MAIN).tex
	rm -rf $(ARXIVDIR)
