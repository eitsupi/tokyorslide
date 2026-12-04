#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#slide(title: none, header: none, footer: none, align: left + horizon)[
  #rect(width: 2.4em, height: 6pt, radius: 3pt, fill: accent)
  #v(0.4em)
  #text(size: 2.8em, weight: "bold", [arfとvscode-R])
  #v(0.8em)
  #text(size: 0.9em, fill: muted, [2026-12-05 Japan.R 2026])
  #v(0.1em)
  #text(size: 0.9em, fill: muted, [\@eitsupi])
]

#slide(title: [自己紹介])[
  #cols(
    align(center + horizon, box(radius: 6pt, clip: true, image("/image/eitsupi.jpg", width: 85%))),
    [
      #text(size: 1.1em, weight: "bold", [\@eitsupi])
      #v(0.2em)
      #set text(size: 0.86em)
      #items(
        [本業：手料理サブスク Tsuklio のデータ周り],
        [副業：Columnar社でApache Arrow ADBC周りの開発],
        [Excelが嫌になりRを使い始めて7年],
        [Rocker、Polars R、arf、vscode-Rなど],
      )
    ],
    ratio: (0.32fr, 0.68fr),
    align: horizon,
  )
]

#slide(title: [前回までのあらすじ])[
  #v(0.4em)
  #row-table(
    ratio: (0.24fr, 0.76fr),
    gutter: 1.1em,
    key([2025年12月], color: muted), [Japan.R 2025でr-polarsの話 #small[（コードはほぼ手書き）]],
    [], [その場でGaoさんにClaude Codeを勧められる],
    key([2026年1月]), [Claude Max（月100ドル）を契約],
    [], [#key([radianをRustで書き直したい], color: warm)],
  )
  #refs[#src([Japan.R 2025の資料], "https://eitsupi.github.io/tokyorslide/japanr2025/")]
]
