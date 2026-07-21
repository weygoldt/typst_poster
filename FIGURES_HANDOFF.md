# Handoff — poster-theme figure variants for the ICN26 electric-eel poster

## One-line goal
Generate proper **poster-themed variants** of 7 figures (1 methods + 6 results),
emitted **from the eeltracker plotting code** (not post-hoc SVG recoloring), so they
share one dark color theme, consistent font sizes, and a landscape format that tiles a
**2×3 results grid**. Replace the current light / hand-inverted SVGs in the poster.

## Where things live
- **Poster** (Typst, self-contained standalone git repo):
  `/home/weygoldt/wrk/analyses/eeltracker/reports/icn26_poster_typst/`
  - Build: `typst compile main.typ poster.pdf` or `./build.sh`. One-page check:
    `./build.sh measure` (A0 = 1189 mm; must stay ≤ that).
  - Figures embed from `figures/` (SVG); layout in `main.typ`; design system in
    `template/poster.typ`. See the poster `README.md`.
- **eeltracker package**: `/home/weygoldt/wrk/analyses/eeltracker/` (uv + ruff, Python
  3.13). Read its `CLAUDE.md` first.
- **Figure conventions — MUST follow**: `src/eeltracker/utils/plotstyle.py` +
  `figsave.py`. All figures use the constructors (`full_page`/`half_page`/`figure`/
  `mosaic`/`blank_figure`), save via `figsave.save_figure`, font **Inter**, 300 dpi,
  deck colors (`plotstyle.CATEGORICAL` + `identity_colors`), never jet/turbo.
  `tests/test_figure_convention.py` fails CI on `figsize=` / numeric `dpi=` outside
  plotstyle/figsave. Also read `docs/guidelines/figure_guidelines.md`.

## Poster dark theme — the color spec (match exactly)
Source of truth: the `dark-theme` dict in `reports/icn26_poster_typst/template/poster.typ`.
- page/figure background: **#000000** (true black; darkest magma ≈ #000004 blends in)
- optional panel tone: **#0e0e13**
- spines / ticks / gridlines: **#2c2c35** (subtle; a touch lighter like #3a3a44 ok for axes)
- primary text (labels/titles): **#f3f0e9** (warm near-white)
- secondary text (ticks/annotations): **#c9c6d1**, muted **#918e9c**
- accent, sparingly (a single highlight): **#f2683c** (coral) — the poster's one loud color
- heatmaps: **magma** (the existing space-use maps already use magma-on-black — match that)
- categorical data: keep deck `plotstyle.CATEGORICAL` (community bars are purple/teal/blue
  #413f80 / #4bc2ad / #3488a6 — read fine on black; verify contrast on black)
- font: **Inter** (already the deck font)

## The 7 figures — current name → generator → what it is
METHODS (1):
1. `prototype_pipeline_overview.svg` → `analyses/_tools/prototype_pipeline_overview.py`
   — per-pulse pipeline schematic.

RESULTS (6) — tile a **2×3 landscape** grid (~1/3 poster width each, ~24 cm displayed):
2. `res_community_active_composition.svg` → `analyses/community/scripts/community_active_composition.py`
   — per-site community composition (stacked bars).
3. `res_community_diel.svg` → `analyses/community/scripts/community_slides.py`
   — per-community & per-site diel activity curves.
4. `hunting_diel.svg` → `analyses/hunting/scripts/hunting_diel.py` — hunting diel figure.
5. **Site-9 day-vs-night space-use heatmap** — NOT a dedicated figure yet (currently
   hand-built in Inkscape as `spaceuse_single.svg`: two magma panels labelled Day / Night,
   electrode grid overlaid, 500 cm scale bar). BUILD it by trimming the existing all-sites
   day/night KDE comparison to **just site 9, day beside night**. Start from
   `analyses/space_use/scripts/` (`space_use_composition.py` / `space_use_classify.py` /
   `space_use_common.py`) and/or `analyses/migration/scripts/daynight_position_kde.py`.
6. `P51_S1_group_size.svg` → `analyses/social/scripts/social_S1_group_size.py`
   — eel group-size estimates.
7. `event__04_site_3.svg` → confirm generator (likely
   `analyses/collective_scenes/scripts/render_event.py`; see also `hunting/scripts/plot_volleys.py`)
   — group-hunting event. **Keep ONLY the first two panels**: the rate window and the
   amplitude-tracklet window.

## The task per module
1. Locate/confirm the generator (pointers above; #5 you create).
2. Save a **poster variant alongside the existing light version** (never drop the light one).
3. **Load-bearing recommendation:** add ONE reusable **"poster" style to `plotstyle.py`**
   (an rc context / helper: black facecolor, near-white text #f3f0e9, magma default cmap,
   subtle #2c2c35 spines/ticks, Inter, a fixed consistent font-size set) + a `figsave`
   option to emit the poster variant. Apply it uniformly to all 7 figures. One style →
   the user's "all graphical elements consistent in color theme" comes for free; avoid
   per-figure recoloring hacks.
4. **Format**: landscape; sized + typed so all 6 result plots have **matching apparent
   font sizes** and fit the 2×3 grid at ~24 cm width. Save space (tight layout, trimmed
   margins, direct labels over legends) but keep fonts readable at that size. Output
   **SVG** into the poster `figures/` with a clear name (user already started a `*_poster*`
   convention, e.g. `deployment_poster_dark.svg`).

## Acceptance — verify IN the poster (ground truth), loop until all pass
Drop the SVGs into `reports/icn26_poster_typst/figures/`, wire `main.typ` to the 2×3
results grid, `typst compile main.typ preview.png --ppi 66`, and READ the render:
- (a) every figure's background is true-black and blends with the page;
- (b) all text near-white and readable;
- (c) **apparent font sizes consistent across all 6 result plots** and ~matching the
  poster's caption scale;
- (d) magma + categorical colors match the theme;
- (e) **no overlapping elements** (labels/ticks/legends/titles/panels);
- (f) landscape, fits the 2×3 grid, poster stays **one A0 page** (`./build.sh measure`).
- Keep `pytest tests/test_figure_convention.py` (+ touched module tests) green.

## Process (ultracode)
- First, design the shared **poster style once** (small workflow/agent) so every figure
  inherits it — consistency by construction.
- Then fan out: one agent per figure to locate its generator + add the poster save, all
  against that shared style (parallel).
- Adversarial verify loop: render each figure in the poster, check the acceptance list,
  loop until every figure passes (consistent fonts / theme / no overlaps / fits 2×3).
- Follow eeltracker `CLAUDE.md` working prefs: run tests AND eyeball the rendered PNG
  before committing; out-of-scope bugs → `TODO.md`.

## Suggested skills
- The eeltracker repo skill **`repo-cleanup`** if you refactor plotstyle.
- Follow the eeltracker `CLAUDE.md` figure-convention rules and the poster `README.md`
  (measure hook, components) for how figures embed.
- Use **ultracode workflows** (fan-out + adversarial verify loops) as above.
