#import "template/poster.typ": *

#show: poster.with(
  title: [The secret social lives of electric eels],
  subtitle: [Passive electric monitoring reveals nocturnal, group-living apex
    predators in the rivers of the Guyana Shield],
  authors: (
    (name: "Patrick Weygoldt",           affil: (1,),   corresponding: true),
    (name: "Sarah Eisele",               affil: (1,)),
    (name: "Nonato Gomes Mendes Junior", affil: (3,)),
    (name: "Douglas Bastos",             affil: (2, 3)),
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
  hero-height: 205mm,
  footer-left: [ICN 2026 · Principles of communication in social groups],
  footer-right: [patrick.weygoldt\@uni-tuebingen.de · #hl[eeltracker]],
)

// ============================ BACKGROUND ====================================
= Background

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 40pt,
  dek[Assumed a solitary hunter\ — found living in groups.],
  [
    Electric eels (#emph[Electrophorus voltai]) are iconic Neotropical predators
    #cite(<desantana2019>), yet long assumed solitary — despite reports of
    coordinated #hl[group hunting] #cite(<bastos2021>).
  ],
  [
    We built portable electrode loggers to eavesdrop on their electric organ
    discharges (EODs) #cite(<catania2019>), plus software that localises fish
    beyond the arrays across #hl[≈70 cumulative days].
  ],
)

// ============================= METHODS ======================================
= Methods

#grid(
  columns: (1fr, 1fr),
  column-gutter: 40pt,
  align: top,
  [
    #keypoint("Autonomous loggers.")[Electrode grids & lines record EODs
      continuously across six days and nights.]
    #keypoint("Deployment.")[16 sites on two rivers of the southern Guyana
      Shield — grids at confluences, lines in side streams.]
  ],
  [
    #keypoint("EODs as intrinsic tags.")[Waveform & timing features separate
      overlapping emitters and link pulses into tracks.]
    #keypoint("Physics-informed localisation.")[Field simulations over electrode
      geometries and eel poses infer positions with uncertainty.]
  ],
)

#v(10pt)

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 40pt,
  align: horizon,
  figure-card(
    image("figures/deployment_dark.svg"),
    caption: cap[Deployment scheme.][Grids at confluences; lines span side
      streams and the main river.],
  ),
  figure-card(
    image("figures/pipeline_dark.svg"),
    caption: cap[Per-pulse pipeline.][Detect → classify → localise → track — a
      position and tracklet per discharge.],
  ),
  stat-row(
    label: "Dataset at a glance",
    cols: 2,
    (value: [≈70],    label: "rec. days"),
    (value: [≈14 TB], label: "raw data"),
    (value: [8+8],    label: "grids / lines"),
    (value: [16],     label: "sites"),
  ),
)

// ============================= RESULTS ======================================
= Results

#align(center, box(width: 86%, grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 40pt,
  align: top,
  figure-card(
    image("figures/community_dark.svg"),
    caption: cap[Structured community.][Eels lead confluence mouths; wave-fish upstream.],
  ),
  figure-card(
    image("figures/hunting_diel_dark.svg"),
    caption: cap[Nocturnal & crepuscular.][Volleys peak at dusk and through the night.],
  ),
  figure-card(
    image("figures/group_size_dark.svg"),
    caption: cap[Groups, not singletons.][Eels co-occur at confluence mouths.],
  ),
)))

#v(7pt)

// the day/night space-use maps are the results hero — half the poster each
#grid(
  columns: (1fr, 1fr),
  column-gutter: 40pt,
  figure-card(
    image("figures/spaceuse_night_dark.svg"),
    caption: cap[Space use — night.][Density concentrates across a confluence — ≈3× denser than midday.],
  ),
  figure-card(
    image("figures/spaceuse_day_dark.svg"),
    caption: cap[Space use — day.][Aggregation loosens and disperses with the
      diel cycle.],
  ),
)

// ============================ TAKE-HOME =====================================
#v(6pt)

#take-home(
  (title: [Diverse nocturnal community],
   body: [Eels signal into a rich nocturnal electric community — not an empty river.]),
  (title: [Night & dusk hunting],
   body: [Hunting peaks at night and dusk, sometimes in small igarapés.]),
  (title: [24/7 social confluences],
   body: [Confluence mouths are occupied around the clock by groups.]),
  (title: [Quantitative ethology],
   body: [Hardware + physics-informed software open a quantitative ethology of electric fishes.]),
)

// ============================ REFERENCES ====================================
#v(6pt)

#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 40pt,
  {
    subhead[References]
    v(6pt)
    bibliography("references.bib", title: none, style: "ieee")
  },
  {
    subhead[Acknowledgements]
    v(6pt)
    context text(fill: palette().muted, size: scale.small)[
      Fieldwork supported by INPA and MPEG; we thank the boat crews and local
      communities. Loggers & analysis pipeline: #hl[eeltracker]. Funded by the DFG.
    ]
  },
)
