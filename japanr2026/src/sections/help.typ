#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#section-title([Helpブラウザ])

#slide(title: [`:help` であいまい検索])[
  #shot("/japanr2026/assets/arf-02-help-browser.png", height: 11em)
  #v(0.3em)
  #align(center, [atusyさんの#src([felpパッケージ], "https://github.com/atusy/felp")を参考にした])
]

#slide(title: [ヘルプページ])[
  #shot("/japanr2026/assets/arf-03-help-topic.png", height: 11em)
  #v(0.3em)
  #align(center, [リンク移動・ページ内検索])
]

#slide(title: [RdをMarkdownに変換])[
  #set block(spacing: 0.35em)
  #node([インストール済みのヘルプDB])
  #darrow()
  #node([r-documentation-rs：Rdを読む#linebreak()rd2qmd-core：Markdownに変換], color: warm)
  #darrow()
  #node([arfで表示])
  #refs[#src([eitsupi/r-documentation-rs], "https://github.com/eitsupi/r-documentation-rs") · #src([eitsupi/rd2qmd], "https://github.com/eitsupi/rd2qmd")]
]
