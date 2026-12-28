# Contributing

Contributions that improve LaTeX portability, TikZ diagram fidelity, accessibility,
or build reproducibility are welcome.

## Local Development & Verification

1. Build both the default vector-TikZ PDF and the PNG-fallback PDF:
   ```sh
   make pdf
   make check
   make pdf-png
   ```
2. Verify installation targets hermetically without mutating `$HOME`:
   ```sh
   STAGE="$(mktemp -d)"
   make install DESTDIR="$STAGE" PREFIX=/usr/local
   make uninstall DESTDIR="$STAGE" PREFIX=/usr/local
   rmdir "$STAGE/usr/local/share/doc" "$STAGE/usr/local/share" "$STAGE/usr/local" "$STAGE/usr" "$STAGE"
   ```
3. Preserve verbatim fidelity of the archived source prose in `article.md`,
   `article_extract.json`, and `dynamic-weird-machine-programming.tex`.

## Commit Guidelines

- Keep commits atomic and self-consistent so every commit builds cleanly.
- Include a short explanatory commit body and a DCO `Signed-off-by:` trailer (`git commit -s`).
