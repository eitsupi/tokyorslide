#import "../theme.typ": *
#import "../components.typ": *
#import "../slide-components.typ": *
#import "@preview/touying:0.8.0": *

#section-title([], [arfのHelpブラウザ])

#slide(title: [felpに着想を得たHelpブラウザ])[
  #shot("/japanr2026/assets/arf-02-help-browser.png", height: 10.4em)
  #v(0.2em)
  #caption([`:help` でインストール済みパッケージのヘルプをまとめてあいまい検索])
  #v(0.15em)
  #note([元ネタは直前に発表されたatusyさんのfelpパッケージ。ターミナルでヘルプを探して読めるのが便利すぎた。])
  #sources([#source([atusy/felp], "https://github.com/atusy/felp")])
]

#slide(title: [ヘルプページの表示])[
  #shot("/japanr2026/assets/arf-03-help-topic.png", height: 15.0em)
  #v(0.2em)
  #caption([RdをMarkdownに変換して表示。リンクを辿る、ページ内検索、戻るにも対応（0.6.0〜）])
]

#slide(title: [ヘルプが表示されるまで])[
  #grid(
    columns: (1fr, auto, 1fr, auto, 1fr, auto, 0.8fr),
    column-gutter: 0.35em,
    align: horizon,
    node([インストール済み#linebreak()パッケージ], sub: [索引 + ヘルプDB]),
    arrow(),
    node([r-documentation-rs], sub: [ヘルプDBをRustで読み#linebreak()Rdの構文木に], color: warm),
    arrow(),
    node([rd2qmd-core], sub: [Rdを#linebreak()Markdownに変換], color: warm),
    arrow(),
    node([arf], sub: [端末に表示]),
  )
  #v(0.8em)
  #feature-list(
    [ヘルプの検索・本文の取得はRust側。Rコードは評価しない],
    [なのでRが計算中でも、別の端末から `arf ipc r-help` で#linebreak()検索・取得できる（エージェントにも便利）],
  )
  #v(0.3em)
  #note([rd2qmdは元々r-polarsのサイト用。Tokyo.R \#121の頃はRからRdを取り出していたが、#linebreak()r-documentation-rs（2026年7月〜）でRを経由しなくてよくなった。])
  #sources([#source([eitsupi/r-documentation-rs], "https://github.com/eitsupi/r-documentation-rs") · #source([eitsupi/rd2qmd], "https://github.com/eitsupi/rd2qmd")])
]
