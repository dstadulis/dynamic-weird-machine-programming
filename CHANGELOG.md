# Changelog

All notable changes to this repository are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2026-12-28

### Added
- Archived verbatim text ([article.md](article.md)), structured metadata and diagram
  specs ([article_extract.json](article_extract.json)), and full-resolution light/dark
  PNG figures (`figures/`) from OpenAI's *Dynamic Weird Machine Programming* article
  (December 15, 2026).
- Authored standalone LaTeX reimplementation (`dynamic-weird-machine-programming.tex`)
  with native vector TikZ recreations of Figure 1 and Figure 2 plus a compile-time
  toggle (`\USEPNGFIGURES`) to embed the archived original PNGs.
- Added portable zero-eval `Makefile` supporting `tectonic`, `xelatex`, `lualatex`,
  and `pdflatex`, alongside `check`, `pdf-png`, and `PREFIX`/`DESTDIR` `install`/`uninstall`.
- Added hardened GitHub Actions CI, Dependabot cooldown config, and community health files.
