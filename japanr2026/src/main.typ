#set text(
  lang: "ja",
  size: 20pt,
  fill: rgb("#f5f6f2"),
  font: "Noto Sans CJK JP",
)
#set par(leading: 0.90em)

#import "@preview/touying:0.8.0": *
#import "theme.typ": deck-theme
#import "components.typ": *

#show: deck-theme.with(
  config-info(
    title: [arfとvscode-R],
    short-title: [arfとvscode-R],
    author: [\@eitsupi],
    date: [Japan.R 2026 · 2026-12-05],
  ),
)

#set text(size: 20pt)
#show raw: set text(font: ("DejaVu Sans Mono", "Noto Sans CJK JP"))

#include "sections/intro.typ"
#include "sections/arf.typ"
#include "sections/help.typ"
#include "sections/ipc.typ"
#include "sections/vscode-r.typ"
#include "sections/closing.typ"
