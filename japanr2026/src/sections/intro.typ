#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#slide(title: none, header: none, footer: none, align: left + horizon)[
  #rect(width: 2.4em, height: 6pt, radius: 3pt, fill: accent)
  #v(0.4em)
  #text(size: 2.2em, weight: "bold", [arfとvscode-R])
  #v(0.8em)
  #text(size: 0.9em, fill: muted, [2026-12-05 Japan.R 2026])
  #v(0.1em)
  #text(size: 0.9em, fill: muted, [\@eitsupi])
]

#slide(title: [自己紹介])[
  #cols(
    align(center + horizon, box(radius: 6pt, clip: true, image("/image/eitsupi.jpg", width: 90%))),
    [
      #text(weight: "bold", [\@eitsupi])
      #v(0.2em)
      #set text(size: 0.85em)
      #items(
        [本業：手料理サブスク Tsuklio のデータ周り],
        [副業：Columnar社でApache Arrow ADBC],
        [Excelが嫌になりRを使い始めて7年],
        [Rocker、Polars Rパッケージ、arf、vscode-R],
      )
    ],
    ratio: (0.22fr, 0.78fr),
    align: horizon,
  )
]

#slide(title: [前回までのあらすじ])[
  #row-table(
    ratio: (0.2fr, 0.8fr),
    gutter: 0.9em,
    grid.cell(align: top, key([2025-12-06], color: muted)), [Japan.R 2025でr-polarsの話#linebreak()#small[（※r-polarsは手書きしていた）]],
    [], [GaoさんにClaude Codeを勧められる],
    key([2026-01-12]), [Claude Maxを契約、最初にarfを作り始める],
  )
  #refs[#src([Japan.R 2025の資料], "https://eitsupi.github.io/tokyorslide/japanr2025/")]
]
