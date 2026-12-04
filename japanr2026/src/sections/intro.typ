#import "../theme.typ": *
#import "../components.typ": *
#import "../slide-components.typ": *
#import "@preview/touying:0.8.0": *

#slide(title: none, header: none, footer: none, align: left + horizon)[
  #text(size: 0.88em, fill: accent, [Japan.R 2026 · 2026-12-05])
  #v(0.65em)
  #text(size: 2.6em, weight: "bold", fill: ink, [arfとvscode-R])
  #v(0.15em)
  #text(size: 1.1em, fill: ink, [Rコンソールを作っていたら、エディターの話になっていた])
  #v(0.92em)
  #text(size: 0.88em, fill: muted, [\@eitsupi])
]

#slide(title: [自己紹介])[
  #two-columns(
    [#align(center, image("/image/eitsupi.jpg", width: 82%))],
    [
      #text(size: 1.05em, weight: "bold", [\@eitsupi])
      #v(0.35em)
      #feature-list(
        [本業：手料理サブスク Tsuklio のデータ周り],
        [副業：Columnar社でApache Arrow ADBC周りの開発],
        [Excelが嫌になりRを使い始めて7年],
        [
          R関連のOSS
          #v(0.2em)
          #list(
            marker: [-],
            indent: 1em,
            body-indent: 0.45em,
            [Rockerプロジェクト（RのDockerイメージ）],
            [Polars Rパッケージ（去年のJapan.Rで発表）],
            [arf（今日の話）],
            [vscode-R（今日の話、いつの間にかメンテナー）],
          )
        ],
      )
    ],
    ratio: (0.30fr, 0.70fr),
    align: horizon,
  )
]

#slide(title: [近況])[
  #v(0.5em)
  #label([助成金], [R Consortiumの助成金に応募してみた #linebreak() #text(fill: warm, [→ 落ちました])])
  #v(0.9em)
  #label([CRAN], [久しぶりにRパッケージ（jdv、後述）をCRANに投稿 #linebreak() #text(fill: warm, [→ 受理まで21日かかって心配になった])])
]

#slide(title: [去年のJapan.Rから])[
  #v(0.3em)
  #grid(
    columns: (0.20fr, 0.80fr),
    row-gutter: 1.05em,
    column-gutter: 0.9em,
    align: horizon,
    text(size: 1.1em, weight: "bold", fill: muted, [2025-12]),
    [
      #text(size: 1.0em, weight: "bold", [Japan.R 2025でr-polarsの話])
      #v(0.1em)
      #text(size: 0.72em, fill: muted, [コードはほぼ手書き。その場でGaoさんにClaude Codeを勧められる])
    ],
    text(size: 1.1em, weight: "bold", fill: accent, [2026-01]),
    [
      #text(size: 1.0em, weight: "bold", [Claude Max（月100ドル）を契約])
      #v(0.1em)
      #text(size: 0.72em, fill: muted, [以後、開発はほぼ全部エージェンティックコーディングに])
    ],
    text(size: 1.1em, weight: "bold", fill: warm, [最初の題材]),
    [
      #text(size: 1.0em, weight: "bold", [「radianをRustで書き直す」])
      #v(0.1em)
      #text(size: 0.72em, fill: muted, [これが後のarf])
    ],
  )
  #sources([#source([Japan.R 2025 発表資料], "https://eitsupi.github.io/tokyorslide/japanr2025/")])
]
