#!/usr/bin/env bash
# Build helper for the Typst poster.
#   ./build.sh          → poster.pdf + preview.png
#   ./build.sh measure  → report content height vs A0 (one-page tuning)
#   ./build.sh watch    → live recompile
set -euo pipefail
cd "$(dirname "$0")"

SRC=main.typ

case "${1:-build}" in
  measure)
    typst compile "$SRC" measure.pdf --input measure=1
    H=$(pdfinfo measure.pdf | awk -F'[ x]+' '/Page size/{print $4}')
    python3 - "$H" <<'PY'
import sys
h = float(sys.argv[1]); mm = h / 72 * 25.4
over = mm - 1189
print(f"content height: {mm:.0f} mm   (A0 = 1189 mm)   overflow: {over:+.0f} mm")
print("FITS ✓" if over <= 0 else "TOO TALL ✗ — trim hero-height / figure widths / gaps")
PY
    rm -f measure.pdf
    ;;
  watch)
    typst watch "$SRC" poster.pdf
    ;;
  *)
    typst compile "$SRC" poster.pdf
    typst compile "$SRC" preview.png --ppi 66
    pages=$(pdfinfo poster.pdf | awk '/Pages/{print $2}')
    echo "built poster.pdf ($pages page[s]) + preview.png"
    [ "$pages" = "1" ] || echo "WARNING: poster is $pages pages — run './build.sh measure' to tune."
    ;;
esac
