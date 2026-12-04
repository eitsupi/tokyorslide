#import "@preview/touying:0.8.0": *
#import "theme.typ": deck-theme, ink

#set text(lang: "ja", size: 22pt, fill: ink, font: "Noto Sans CJK JP")
#set par(leading: 0.75em)
#show raw: set text(font: ("DejaVu Sans Mono", "Noto Sans CJK JP"))

#show: deck-theme.with(
  config-info(
    title: [arfとvscode-R],
    author: [\@eitsupi],
    date: [Japan.R 2026 · 2026-12-05],
  ),
)

#include "sections/intro.typ"
#include "sections/arf.typ"
#include "sections/help.typ"
#include "sections/ipc.typ"
#include "sections/vscode-r.typ"
#include "sections/closing.typ"
