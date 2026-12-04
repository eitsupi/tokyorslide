#import "@preview/touying:0.8.0": *
#import themes.stargazer: stargazer-theme

#let paper = rgb("#fbfaf7")
#let ink = rgb("#1d2430")
#let muted = rgb("#6b7480")
#let accent = rgb("#0f7c8c")
#let warm = rgb("#d9622b")
#let line-color = rgb("#e2ded5")
#let panel = rgb("#f0ede6")
#let code-bg = rgb("#1f2430")

#let deck-header(self) = {
  if self.store.title != none {
    block(width: 100%, inset: (top: 0.8em, x: 2.0em))[
      #grid(
        columns: (auto, 1fr),
        column-gutter: 0.5em,
        align: horizon,
        rect(width: 5pt, height: 1.25em, radius: 2pt, fill: accent),
        text(size: 1.2em, weight: "bold", fill: ink, self.store.title),
      )
    ]
  }
}

#let deck-footer(self) = {
  set text(size: 10pt, fill: muted)
  block(width: 100%, inset: (bottom: 0.7em, x: 2.0em))[
    #grid(
      columns: (1fr, auto),
      align: (left, right),
      [Japan.R 2026 · \@eitsupi],
      context utils.slide-counter.display(),
    )
  ]
}

#let deck-theme = stargazer-theme.with(
  aspect-ratio: "16-9",
  align: horizon + left,
  progress-bar: false,
  footer-columns: (1fr,),
  config-colors(
    primary: accent,
    primary-dark: accent,
    secondary: paper,
    tertiary: warm,
    neutral-lightest: paper,
    neutral-darkest: ink,
  ),
  config-common(
    breakable: false,
    detect-overflow: true,
    nontight-list-enum-and-terms: true,
  ),
  config-page(
    fill: paper,
    margin: (top: 3.3em, bottom: 1.9em, x: 2.0em),
  ),
  config-store(
    navigation: none,
    header: deck-header,
    footer: deck-footer,
  ),
)
