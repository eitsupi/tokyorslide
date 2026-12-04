#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#section-title([Helpブラウザ])

#slide(title: [Helpブラウザ])[
  #shot("/japanr2026/assets/arf-02-help-browser.png", height: 13.5em)
  #v(0.3em)
  #align(center, text(size: 0.85em, [`:help` でインストール済みパッケージのヘルプをあいまい検索]))
  #refs[参考：#src([atusy/felp], "https://github.com/atusy/felp")]
]

#slide(title: [ヘルプページ])[
  #shot("/japanr2026/assets/arf-03-help-topic.png", height: 13.5em)
  #v(0.3em)
  #align(center, text(size: 0.85em, [リンク移動、ページ内検索、戻る（0.6.0〜）]))
]

#slide(title: [RdをMarkdownに変換])[
  #v(0.3em)
  #grid(
    columns: (0.9fr, auto, 1.3fr, auto, 1fr, auto, 0.7fr),
    column-gutter: 0.35em,
    align: horizon,
    node([ヘルプDB], sub: [各パッケージ内]),
    rarrow,
    node([r-documentation-rs], sub: [Rdを読む], color: warm),
    rarrow,
    node([rd2qmd-core], sub: [Markdownに], color: warm),
    rarrow,
    node([arf], sub: [端末に表示]),
  )
  #v(1.0em)
  #items(
    [ヘルプの検索と表示にRを使わない],
    [Rが計算中でも別の端末から `arf ipc r-help` で引ける],
  )
  #refs[#src([eitsupi/r-documentation-rs], "https://github.com/eitsupi/r-documentation-rs") · #src([eitsupi/rd2qmd], "https://github.com/eitsupi/rd2qmd")]
]
