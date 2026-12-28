# Dynamic Weird Machine Programming (LaTeX Archival Reimplementation)

Standalone archival repository containing the verbatim text, structured metadata, original full-resolution light/dark PNG figures, and a publication-grade LaTeX reimplementation of the OpenAI Security Research article:

- **Title:** Dynamic Weird Machine Programming
- **Subtitle:** Driving a live heap corruption exploit with a reasoning model.
- **Author:** Dave Aitel, Member of Technical Staff at OpenAI
- **Published:** December 15, 2026
- **Canonical URL:** https://openai.com/index/dynamic-weird-machine-programming/
- **Vulnerability Tracked:** `CVE-2026-123007` (NGINX Open Source fixed in `1.31.9` and `1.30.7`)

## Repository Contents

- `dynamic-weird-machine-programming.tex` — Complete LaTeX reimplementation (`tectonic`, `xelatex`, `lualatex`, and `pdflatex` compatible). Renders Figure 1 and Figure 2 as native vector TikZ diagrams by default, with a compile-time switch (`\def\USEPNGFIGURES{}`) to embed the original raster light-theme PNGs instead.
- `Makefile` — Zero-eval build, verification, and `PREFIX`/`DESTDIR` documentation installation targets.
- `article.md` — Verbatim Markdown capture of the source article with YAML frontmatter and inline links.
- `article_extract.json` — Structured metadata, link inventory, SHA-256 checksums, and diagram node/edge specs.
- `figures/` — Original full-resolution lossless PNG assets (light and dark desktop variants for Figure 1 and Figure 2, plus the 4K social banner).

## Building

```sh
# Build PDF with native vector TikZ figures (default)
make

# Build alternate PDF embedding the original light-theme PNG figures
make pdf-png

# Inspect PDF metadata / page count
make check

# Install compiled PDF and archival sources under ~/.local/share/doc/dynamic-weird-machine-programming
make install

# Cleanly remove installed files
make uninstall
```

Override `PREFIX` or `DESTDIR` as needed (e.g., `make install DESTDIR=/tmp/stage PREFIX=/usr/local`).

## Attribution

All article text and original diagram designs are authored by Dave Aitel / OpenAI and archived here strictly for reference and offline LaTeX typesetting.
