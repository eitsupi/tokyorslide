#import "@preview/touying:0.8.0": *
#import "theme.typ": *

#let section-title(title) = slide(
  title: none,
  header: none,
  footer: none,
  align: left + horizon,
)[
  #rect(width: 2.4em, height: 6pt, radius: 3pt, fill: accent)
  #v(0.3em)
  #text(size: 2.3em, weight: "bold", fill: ink, title)
]

#let items(..xs) = {
  set list(marker: text(fill: accent, [•]), indent: 0.3em, body-indent: 0.5em, spacing: 0.75em)
  list(..xs.pos())
}

#let sub-items(..xs) = {
  set list(marker: text(fill: muted, [–]), indent: 0.2em, body-indent: 0.45em, spacing: 0.45em)
  set text(size: 0.9em)
  list(..xs.pos())
}

#let cols(..xs, ratio: (1fr, 1fr), gutter: 1.2em, align: top) = grid(
  columns: ratio,
  column-gutter: gutter,
  align: align,
  ..xs.pos(),
)

#let shot(path, height: 14em, width: auto) = align(center, box(
  radius: 6pt,
  clip: true,
  stroke: 0.6pt + line-color,
  image(path, height: height, width: width, fit: "contain"),
))

#let small(body) = text(size: 0.68em, fill: muted, body)

#let src(label, url) = link(url, text(fill: accent, label))

#let refs(body) = place(bottom + left, dy: -0.2em, text(size: 10.5pt, fill: muted, body))

#let code(body) = block(
  width: 100%,
  fill: code-bg,
  radius: 6pt,
  inset: (x: 0.8em, y: 0.65em),
  text(size: 0.78em, fill: rgb("#e8ecef"), body),
)

#let node(body, sub: none, color: accent) = block(
  width: 100%,
  fill: white,
  stroke: 1.2pt + color,
  radius: 6pt,
  inset: (x: 0.5em, y: 0.45em),
  align(center, [
    #text(size: 0.82em, weight: "bold", fill: ink, body)
    #if sub != none {
      v(0.05em)
      text(size: 0.62em, fill: muted, sub)
    }
  ]),
)

#let rarrow = align(center + horizon, text(size: 1.0em, fill: accent, [→]))
#let darrow(label: none) = align(center, text(size: 0.8em, fill: accent, if label == none [↓] else [↓ #label]))

#let row-table(..xs, ratio: (0.22fr, 0.78fr), gutter: 0.95em) = grid(
  columns: ratio,
  row-gutter: gutter,
  column-gutter: 0.8em,
  ..xs.pos(),
)

#let key(body, color: accent) = text(weight: "bold", fill: color, body)
