#import "@preview/touying:0.8.0": *
#import "theme.typ": deck-theme, ink


#show: deck-theme.with(
  config-info(
    title: [arfとvscode-R],
    author: [\@eitsupi],
    date: [Japan.R 2026 · 2026-12-05],
  ),
)

// The theme's init sets the text size, so override it here.
#set text(lang: "ja", size: 26pt, fill: ink, font: "Noto Sans CJK JP")
#set par(leading: 0.65em)
#show raw: set text(font: ("DejaVu Sans Mono", "Noto Sans CJK JP"), size: 1.2em)

#include "sections/intro.typ"
#include "sections/arf.typ"
#include "sections/help.typ"
#include "sections/ipc.typ"
#include "sections/vscode-r.typ"
#include "sections/closing.typ"
