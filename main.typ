#import "template/poster.typ": *

#show: poster.with(
  title: [The secret social lives of electric eels],
  subtitle: [Passive electric monitoring to track nocturnal, group-living apex
    predators in Neotropical streams],
  authors: (
    (name: "Patrick Weygoldt",           affil: (1,),   corresponding: true),
    (name: "Sarah Eisele",               affil: (1,)),
    (name: "Raimundo N. Gomes Mendes Júnior", affil: (2,)),
    (name: "Douglas Bastos",             affil: (3,)),
    (name: "David de Santana",           affil: (4,)),
    (name: "Jan Benda",                  affil: (1,)),
  ),
  affiliations: (
    "University of Tübingen",
    "University of São Paulo",
    "INPA, Manaus",
    "MPEG, Belém",
  ),
  hero: image("figures/hero_crop.png"),
  hero-height: 240mm,
  title-width: 52%,
  footer-left: [ICN 2026 · Electric fish satellite meeting],
  footer-right: [patrick.weygoldt\@uni-tuebingen.de · #hl[eeltracker]],
)

// ============================ BACKGROUND ====================================
= Background

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 40pt,
  align: horizon,
  [
    Electric eels (#emph[Electrophorus voltai]) are iconic Neotropical predators
    #cite(<desantana2019>), yet long assumed solitary, despite reports of
    coordinated #hl[group hunting] #cite(<bastos2021>).
  ],
  [
    We built portable electrode loggers to eavesdrop on their electric organ
    discharges (EODs) #cite(<catania2019>), plus software that localises fish
    beyond the arrays.
  ],
  stat-row(
    label: "Dataset at a glance",
    cols: 3,
    label-side: true,
    value-size: 24pt,
    inset: 22pt,
    row-gutter: 15pt,
    (value: [2],      label: "rivers"),
    (value: [14 TB], label: "raw data"),
    (value: [16],     label: "rec. sites"),
    (value: [70],    label: "cum. rec. days"),
    (value: [8+8],    label: "grids / lines"),
    (value: [13 M],  label: "eel EODs"),
  ),
)

// ============================= METHODS ======================================
= Methods

#grid(
  columns: (1fr, 0.72fr, 0.72fr, 1.5fr),
  column-gutter: 40pt,
  align: top,
  [
    #keypoint("Autonomous loggers.")[Grids & lines record EODs day and night.]
    #keypoint("Deployment.")[16 sites; grids at confluences, lines in side streams.]
    #keypoint("EODs as intrinsic tags.")[Waveform & timing split overlapping emitters into tracks.]
    #keypoint("Physics-informed localisation.")[Field simulations infer eel positions with uncertainty.]
  ],
  figure-card(
    image("figures/deployment_poster_dark.svg"),
    caption: cap[Deployment scheme.][Grids at confluences; lines span side
      streams and the main river.],
  ),
  figure-card(
    image("figures/grid1.png"),
    caption: cap[Electrode grid.][4x4 electrodes, 180x180cm, fully collapsable],
  ),
  figure-card(
    image("figures/pipeline_dark.svg"),
    caption: cap[Per-pulse pipeline.][Detect → classify → localise → track; a position and tracklet per discharge.],
  ),
)

// ============================= RESULTS ======================================
= Results

// feature row: space-use heatmap + community (larger)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 40pt,
  align: top,
  figure-card(
    image("figures/spaceuse_single.svg"),
    caption: cap[Space use, day vs night.][Localised eel density concentrates across a confluence at night, ≈3× denser than midday.],
  ),
  figure-card(
    image("figures/community_dark.svg"),
    caption: cap[Structured community.][Eels lead confluence mouths; wave-fish upstream.],
  ),
)

#v(13pt)

// supporting row: three plots
#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 40pt,
  align: top,
  figure-card(
    image("figures/hunting_diel_dark.svg"),
    caption: cap[Nocturnal & crepuscular.][Volleys peak at dusk and through the night.],
  ),
  figure-card(
    image("figures/group_size_dark.svg"),
    caption: cap[Groups, not singletons.][Eels co-occur at confluence mouths.],
  ),
  figure-card(
    image("figures/community_dark.svg"),
    caption: cap[Placeholder.][A fifth result plot goes here.],
  ),
)

// ===================== TAKE-HOME + REFERENCES (two columns) =================
#v(14pt)

#grid(
  columns: (1.2fr, 1fr),
  column-gutter: 44pt,
  align: top,
  // LEFT: take-home conclusions as a 2×2 grid
  take-home(
    cols: 2,
    (title: [Diverse nocturnal community],
     body: [Eels signal into a rich nocturnal electric community, not an empty river.]),
    (title: [Night & dusk hunting],
     body: [Hunting peaks at night and dusk, sometimes in small igarapés.]),
    (title: [24/7 social confluences],
     body: [Confluence mouths are occupied around the clock by groups.]),
    (title: [Quantitative ethology],
     body: [Hardware + physics-informed software open a quantitative ethology of electric fishes.]),
  ),
  // RIGHT: references above acknowledgements
  {
    subhead[References]
    v(8pt)
    bibliography("references.bib", title: none, style: "poster.csl")
    v(24pt)
    subhead[Acknowledgements]
    v(8pt)
    context text(fill: palette().muted, size: scale.small)[
      Fieldwork supported by INPA and MPEG; we thank the boat crews and local
      communities. Loggers & analysis pipeline: #hl[eeltracker]. Funded by the DFG.
    ]
  },
)

// ============================ CALL TO ACTION ================================
#v(10pt)

#context block(
  width: 100%,
  fill: palette().accent.transparentize(90%),
  stroke: (left: 4pt + palette().accent),
  radius: 6pt,
  inset: (x: 24pt, y: 15pt),
  {
    set text(size: scale.body)
    text(fill: palette().accent, weight: 700)[Curious about the bigger picture?]
    h(12pt)
    text(fill: palette().body)[I'm also giving a talk in the
      #emph[Principles of communication in social groups] symposium. Come along
      for the story behind these data.]
  },
)
