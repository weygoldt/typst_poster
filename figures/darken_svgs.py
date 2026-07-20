#!/usr/bin/env python3
"""Dark-mode a light-background figure SVG for the dark poster theme.

Strategy: invert only *grayscale* colors (white<->black, light-gray<->dark-gray)
so figure backgrounds, axes, text and gridlines flip to dark mode while every
*saturated* data color (magma, categorical bars, box colors, map fills) is left
untouched. Writes <name>_dark.svg next to each input; originals are never
overwritten.

    python3 darken_svgs.py *.svg
"""
import re, sys, glob

SURFACE = "#000000"  # inverted white -> pure black (bare figures on a black page)
# saturated map fills that survive inversion but should still read dark:
MAP_DARKEN = {"#b5d6a4": "#20362a", "#a4c4d6": "#1b333f", "#c4a87c": "#3a3022"}

def _rgb(h): return int(h[1:3], 16), int(h[3:5], 16), int(h[5:7], 16)
def _is_gray(h, thr=18):
    r, g, b = _rgb(h); return max(r, g, b) - min(r, g, b) <= thr
def _invert_gray(h):
    if h.lower() == "#ffffff": return SURFACE
    r, g, b = _rgb(h); inv = 255 - round(0.299*r + 0.587*g + 0.114*b)
    return f"#{inv:02x}{inv:02x}{inv:02x}"

def darken(text):
    for c in set(re.findall(r"#[0-9a-fA-F]{6}", text)):
        if _is_gray(c.lower()):
            text = re.sub(re.escape(c), _invert_gray(c.lower()), text, flags=re.IGNORECASE)
    for a, b in MAP_DARKEN.items():
        text = re.sub(re.escape(a), b, text, flags=re.IGNORECASE)
    return text

def main(args):
    files = [f for pat in (args or ["*.svg"]) for f in glob.glob(pat)
             if not f.endswith("_dark.svg")]
    for f in files:
        out = f[:-4] + "_dark.svg"
        open(out, "w", encoding="utf-8").write(
            darken(open(f, encoding="utf-8", errors="ignore").read()))
        print("wrote", out)

if __name__ == "__main__":
    main(sys.argv[1:])
