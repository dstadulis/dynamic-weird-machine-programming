# SPDX-License-Identifier: MIT
# Standalone LaTeX build & documentation install Makefile
# Source: https://openai.com/index/dynamic-weird-machine-programming/

NAME     := dynamic-weird-machine-programming
TEX_SRC  := $(NAME).tex
PDF_OUT  := $(NAME).pdf
PNG_PDF  := $(NAME)-png.pdf

PREFIX   ?= $(HOME)/.local
DESTDIR  ?=
DOCDIR   := $(DESTDIR)$(PREFIX)/share/doc/$(NAME)
FIGDIR   := $(DOCDIR)/figures

TECTONIC := $(shell PATH="/opt/homebrew/bin:/usr/local/bin:$(PATH)" command -v tectonic 2>/dev/null)
XELATEX  := $(shell PATH="/Library/TeX/texbin:/opt/homebrew/bin:/usr/local/bin:$(PATH)" command -v xelatex 2>/dev/null)
LUALATEX := $(shell PATH="/Library/TeX/texbin:/opt/homebrew/bin:/usr/local/bin:$(PATH)" command -v lualatex 2>/dev/null)
PDFLATEX := $(shell PATH="/Library/TeX/texbin:/opt/homebrew/bin:/usr/local/bin:$(PATH)" command -v pdflatex 2>/dev/null)

FIGURES  := \
	figures/fig1-dwmp-light.png \
	figures/fig1-dwmp-dark.png \
	figures/fig2-nginx-blocked-overwrite-light.png \
	figures/fig2-nginx-blocked-overwrite-dark.png \
	figures/social-og-banner.png

.PHONY: all pdf pdf-png check install uninstall clean

all: pdf

pdf: $(PDF_OUT)

$(PDF_OUT): $(TEX_SRC) $(FIGURES)
	@if [ -n "$(TECTONIC)" ]; then \
		"$(TECTONIC)" -X compile --outdir . "$(TEX_SRC)"; \
	elif [ -n "$(XELATEX)" ]; then \
		"$(XELATEX)" -interaction=nonstopmode -halt-on-error "$(TEX_SRC)" && \
		"$(XELATEX)" -interaction=nonstopmode -halt-on-error "$(TEX_SRC)"; \
	elif [ -n "$(LUALATEX)" ]; then \
		"$(LUALATEX)" -interaction=nonstopmode -halt-on-error "$(TEX_SRC)" && \
		"$(LUALATEX)" -interaction=nonstopmode -halt-on-error "$(TEX_SRC)"; \
	elif [ -n "$(PDFLATEX)" ]; then \
		"$(PDFLATEX)" -interaction=nonstopmode -halt-on-error "$(TEX_SRC)" && \
		"$(PDFLATEX)" -interaction=nonstopmode -halt-on-error "$(TEX_SRC)"; \
	else \
		echo "Error: no TeX engine found (tectonic, xelatex, lualatex, or pdflatex)" >&2; \
		exit 1; \
	fi

pdf-png: $(PNG_PDF)

$(PNG_PDF): $(TEX_SRC) $(FIGURES)
	@if [ -n "$(TECTONIC)" ]; then \
		printf '\\def\\USEPNGFIGURES{}\\input{%s}\n' "$(TEX_SRC)" | "$(TECTONIC)" -X compile --outdir . - && \
		mv -f texput.pdf "$(PNG_PDF)"; \
	elif [ -n "$(XELATEX)" ]; then \
		"$(XELATEX)" -interaction=nonstopmode -halt-on-error -jobname="$(NAME)-png" '\def\USEPNGFIGURES{}\input{$(TEX_SRC)}' && \
		"$(XELATEX)" -interaction=nonstopmode -halt-on-error -jobname="$(NAME)-png" '\def\USEPNGFIGURES{}\input{$(TEX_SRC)}'; \
	elif [ -n "$(LUALATEX)" ]; then \
		"$(LUALATEX)" -interaction=nonstopmode -halt-on-error -jobname="$(NAME)-png" '\def\USEPNGFIGURES{}\input{$(TEX_SRC)}' && \
		"$(LUALATEX)" -interaction=nonstopmode -halt-on-error -jobname="$(NAME)-png" '\def\USEPNGFIGURES{}\input{$(TEX_SRC)}'; \
	elif [ -n "$(PDFLATEX)" ]; then \
		"$(PDFLATEX)" -interaction=nonstopmode -halt-on-error -jobname="$(NAME)-png" '\def\USEPNGFIGURES{}\input{$(TEX_SRC)}' && \
		"$(PDFLATEX)" -interaction=nonstopmode -halt-on-error -jobname="$(NAME)-png" '\def\USEPNGFIGURES{}\input{$(TEX_SRC)}'; \
	else \
		echo "Error: no TeX engine found (tectonic, xelatex, lualatex, or pdflatex)" >&2; \
		exit 1; \
	fi

check: $(PDF_OUT)
	@test -s "$(PDF_OUT)"
	@if command -v pdfinfo >/dev/null 2>&1; then \
		pdfinfo "$(PDF_OUT)" | grep -E '^(Title|Author|Pages|Page size):'; \
	elif [ -x /opt/homebrew/bin/pdfinfo ]; then \
		/opt/homebrew/bin/pdfinfo "$(PDF_OUT)" | grep -E '^(Title|Author|Pages|Page size):'; \
	fi

install: $(PDF_OUT)
	install -d "$(DOCDIR)"
	install -d "$(FIGDIR)"
	install -m 0644 "$(PDF_OUT)" "$(DOCDIR)/$(PDF_OUT)"
	install -m 0644 "$(TEX_SRC)" "$(DOCDIR)/$(TEX_SRC)"
	install -m 0644 article.md "$(DOCDIR)/article.md"
	install -m 0644 article_extract.json "$(DOCDIR)/article_extract.json"
	install -m 0644 figures/fig1-dwmp-light.png "$(FIGDIR)/fig1-dwmp-light.png"
	install -m 0644 figures/fig1-dwmp-dark.png "$(FIGDIR)/fig1-dwmp-dark.png"
	install -m 0644 figures/fig2-nginx-blocked-overwrite-light.png "$(FIGDIR)/fig2-nginx-blocked-overwrite-light.png"
	install -m 0644 figures/fig2-nginx-blocked-overwrite-dark.png "$(FIGDIR)/fig2-nginx-blocked-overwrite-dark.png"
	install -m 0644 figures/social-og-banner.png "$(FIGDIR)/social-og-banner.png"

uninstall:
	rm -f \
		"$(DOCDIR)/$(PDF_OUT)" \
		"$(DOCDIR)/$(TEX_SRC)" \
		"$(DOCDIR)/article.md" \
		"$(DOCDIR)/article_extract.json" \
		"$(FIGDIR)/fig1-dwmp-light.png" \
		"$(FIGDIR)/fig1-dwmp-dark.png" \
		"$(FIGDIR)/fig2-nginx-blocked-overwrite-light.png" \
		"$(FIGDIR)/fig2-nginx-blocked-overwrite-dark.png" \
		"$(FIGDIR)/social-og-banner.png"
	-rmdir "$(FIGDIR)" 2>/dev/null || true
	-rmdir "$(DOCDIR)" 2>/dev/null || true

clean:
	rm -f \
		"$(PDF_OUT)" \
		"$(PNG_PDF)" \
		texput.pdf \
		"$(NAME).aux" \
		"$(NAME).log" \
		"$(NAME).out" \
		"$(NAME).toc" \
		"$(NAME).fls" \
		"$(NAME).fdb_latexmk" \
		"$(NAME).synctex.gz" \
		"$(NAME)-png.aux" \
		"$(NAME)-png.log" \
		"$(NAME)-png.out" \
		"$(NAME)-png.toc"
