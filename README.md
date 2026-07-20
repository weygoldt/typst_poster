# Sleek scientific poster — Typst template

A flexible, **Apple-inspired scientific poster** template for
[Typst](https://typst.app). A0 portrait, dark mode, one confident accent, an
Inter type scale, hairline rules, soft rounded panels, and a full-bleed hero.
Built to be **composed** from reusable blocks — not filled into a fixed grid.

![preview](preview.png)

The worked example (`main.typ`) reproduces an electric-eel field-ecology poster,
but every piece is generic.

---

## Requirements

- **Typst 0.13+** (developed on 0.15.1). Install: `cargo install typst-cli`, or
  see [typst.app/docs](https://typst.app/docs).
- Fonts (must be installed system-wide so `typst fonts` sees them):
  - **Inter** and **Inter Display** — <https://rsms.me/inter/>
  - **JetBrainsMono NF** (section numbers / mono) — optional; falls back gracefully.

Check with `typst fonts | grep -i inter`.

## Build

```sh
typst compile main.typ poster.pdf          # → A0 PDF, print-ready
typst watch   main.typ poster.pdf          # live recompile while editing
typst compile main.typ preview.png --ppi 66   # a screen-sized PNG proof
```

A tiny helper is included:

```sh
./build.sh            # compiles the PDF + a preview PNG
./build.sh measure    # prints the content height (see "Fitting one page")
```

---

## Quick start

```typ
#import "template/poster.typ": *

#show: poster.with(
  title:    [Your poster title],
  subtitle: [One-line dek that frames the contribution],
  authors: (
    (name: "Ada Lovelace",  affil: (1,), corresponding: true),
    (name: "Alan Turing",   affil: (1, 2)),
  ),
  affiliations: (
    "Analytical Engine Institute",
    "Bletchley Park",
  ),
  hero: image("figures/hero.png"),   // full-bleed banner behind the title
)

= Background
Body text with an #hl[accent highlight] and a citation #cite(<key>).

= Results
#figure-card(image("figures/plot.svg"), caption: cap[Lead.][the rest.])
```

Then write content using the components below. Section headings (`=`) become the
numbered `01 / 02 / 03` section headers automatically.

---

## `poster(..)` parameters

| parameter | default | purpose |
|---|---|---|
| `title` | — | poster title (content) |
| `subtitle` | `none` | one-line dek under the title |
| `authors` | `()` | array of `(name: str, affil: (int,), corresponding: bool)` |
| `affiliations` | `()` | array of strings; numbered `¹²³…` to match `affil` markers |
| `hero` | `none` | `image(..)` banner; if `none`, a clean title band is used |
| `hero-height` | `335mm` | height of the hero band (the example uses `240mm`) |
| `title-width` | `66%` | width of the title/author column over the hero (narrow it to wrap the title onto more lines and keep hero art clear on the right) |
| `theme` | `dark-theme` | palette dict (`dark-theme` / `light-theme` / your own) |
| `accent` | `none` | shortcut to override just the accent color |
| `side` | `46mm` | left/right page margin (hero bleeds past it) |
| `paper` | `"a0"` | any Typst paper size |
| `flipped` | `false` | set `true` for landscape |
| `footer-left` / `footer-right` | `none` | footer content |

**Corresponding authors** are underlined in the accent color. Affiliation
markers are superscripts that index into `affiliations`.

---

## Components

All are exported from `template/poster.typ`.

- `#section(title, number: auto)` — numbered header + hairline rule. Auto-numbers;
  usually you just write `= Title` and let the show-rule call it.
- `#subhead[Title]` — lighter heading inside a card/column.
- `#stat-row(label: "…", (value: [≈70], label: "days"), …)` — the "at a glance"
  keynote number strip. `cols:` sets stats-per-row (e.g. `cols: 2` for a 2×2 block); `label-side: true`
  puts the descriptor in its own left column (3-column box, saves height);
  `value-size:` / `inset:` shrink it further.
  (Note: in Typst markup `~` is a non-breaking space — use `≈` or `#"~70"` for a tilde.)
- `#figure-card(image(..), caption: cap[Lead.][rest.])` — a figure with a caption
  below. **Bare by default** (no panel — the figure sits on the canvas), which
  suits dark-background figures on the dark poster. The image fills the available
  width, so control its size by the grid column you place it in. Pass
  **`boxed: true`** for a bordered card, or **`paper: true`** for a light "paper"
  tile (with a dark caption) when a figure has a light/white background.
- `#cap[Bold lead.][muted remainder.]` — the standard bold-lead caption
  (auto-adapts to `paper:` cards).
- `#keypoint("Lead.")[body]` — a methods-style list item with a bold lead term.
- `#dek[One-line hook]` — an accent lead-in / dek under a section head.
- `#pull-stat("Label", [3×], [supporting line])` — a promoted big-number card.
- `#take-home(title: "Take-home", (title: […], body: […]), …)` — the
  accent-topped conclusions band; `cols:` sets points-per-row (e.g. `cols: 2`
  for a 2×2 block in a narrow column).
- `#card(body, fill: …, inset: …)` — a bare rounded panel.
- `#hl[…]` / `#hl2[…]` — inline highlight in the primary / secondary accent.
- `#eyebrow[label]` — small tracked all-caps label.
- `#cols(a, b, c)` — equal-width columns with a sensible gutter.
- `#gap(h: 34pt)` — vertical rhythm between blocks.

Everything is **theme-aware** — components read the live palette, so a
`poster(theme: …)` swap (or `accent: …`) recolors the whole poster, including
`dek`, `pull-stat`, and paper captions.

### Layout

Compose freely with Typst's own `grid` for asymmetric layouts (the example uses
2- and 3-column grids). Because `figure-card` images fill their column, a figure's
height = column-width ÷ aspect-ratio — so **pick column widths to size figures**.

---

## Theming

The palette is a dict of color *roles* (`bg`, `surface`, `surface-2`, `border`,
`ink`, `body`, `muted`, `faint`, `accent`, `accent-2`). Two presets ship:
`dark-theme` (default) and `light-theme`.

```typ
// just change the accent:
#show: poster.with(accent: rgb("#3b82f6"), ..)

// or a full custom theme:
#let mytheme = dark-theme + (accent: rgb("#12b981"), bg: rgb("#0b0d12"))
#show: poster.with(theme: mytheme, ..)

// light mode:
#show: poster.with(theme: light-theme, ..)
```

## Citations

Standard Typst: `#cite(<key>)` in text, and `#bibliography("references.bib")`
where you want the list (styled for dark mode automatically). Any CSL/Hayagriva
style works; the example ships **`poster.csl`** — a compact style that renders
each entry as a one-liner (first author + year + short title + journal
abbreviation), ideal for a poster. Use a full style like `"ieee"` for verbose
references.

## Dark-mode figures

On a black poster, light-background plots clash. `figures/darken_svgs.py` converts
a light SVG to dark mode by inverting only its *grayscale* colors (backgrounds,
axes, text) while leaving saturated data colors (magma, categorical, box fills)
untouched — originals are kept as `<name>.svg`, output is `<name>_dark.svg`:

```sh
cd figures && python3 darken_svgs.py *.svg
```

---

## Fitting one page

A poster is exactly **one page**. Because content is dense, the template has a
measurement hook: compile with `--input measure=1` and the page grows to fit its
content, so the reported page height tells you how far over/under A0 you are.

```sh
typst compile main.typ measure.pdf --input measure=1
pdfinfo measure.pdf | grep 'Page size'   # height in pt; A0 = 3370.4 pt = 1189 mm
```

`./build.sh measure` does this and prints the overflow in mm. Tune `hero-height`,
figure column widths, and inter-block `#v()` gaps until it's ≤ 1189 mm, then do
the real `typst compile`.

---

## Files

```
main.typ              the worked example (edit this for your poster)
template/poster.typ   the design system — components + the poster() show-rule
references.bib        example bibliography
poster.csl            compact one-line citation style (first author, year, title, journal)
figures/              example figures + darken_svgs.py (dark-mode light SVGs)
build.sh              compile + preview + measure helper
```
