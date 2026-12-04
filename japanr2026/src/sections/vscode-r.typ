#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#section-title([vscode-R])

#slide(title: [2026年のvscode-R])[
  #set text(size: 0.92em)
  #row-table(
    ratio: (0.36fr, 0.64fr),
    gutter: 0.7em,
    key([2026-09-27 3.0.0]), [sess・jgd],
    key([2026-11-09 3.4.0]), [jgdを拡張専用ライブラリへ],
    key([3.6.0に向けて], color: muted), [データビューアーをjdvに置き換え中],
  )
  #refs[#src([CHANGELOG], "https://github.com/REditorSupport/vscode-R/blob/main/CHANGELOG.md") · #src([Releases], "https://github.com/REditorSupport/vscode-R/releases")]
]

#slide(title: [sess：RとVS Codeの通信])[
  #key([3.0.0：ファイル監視からローカルのIPCへ])
  #block(inset: (left: 0.8em), [ターミナルのRの中でsessが動き、#linebreak()変数一覧などをVS Codeに返す])
  #v(0.8em)
  #key([計画中：通信にarf IPCも選べるように], color: warm)
  #refs[#src([vscode-R \#1859], "https://github.com/REditorSupport/vscode-R/issues/1859")]
]

#slide(title: [vscode-Rでプロットとデータを見る])[
  #shot("/japanr2026/assets/vscode-r-plot-table.png", height: 8.8em)
  #v(0.4em)
  #grid(
    columns: (1fr, 1fr),
    align: top,
    align(center, [#key([jgd])：プロット]),
    align(center, [#key([jdv])：データ]),
  )
  #refs[#src([REditorSupport/vscode-R], "https://github.com/REditorSupport/vscode-R")]
]

#slide(title: [renvのプロジェクトでプロットを見る])[
  #text([jgdが必要なら、同意を得て拡張専用ライブラリへ])
  #block(inset: (left: 0.8em), [→ #key([renvのプロジェクトライブラリはそのまま])])
  #v(0.8em)
  #key([計画中：sessの通信もarf IPCで], color: warm)
  #block(inset: (left: 0.8em), [arf経由なら、通信に processx・later・jsonlite が不要])
  #v(0.4em)
  #small[jgdの管理導入は3.4.0]
  #refs[#src([vscode-R \#1907], "https://github.com/REditorSupport/vscode-R/pull/1907") · #src([\#1859], "https://github.com/REditorSupport/vscode-R/issues/1859") · #src([sessのDESCRIPTION], "https://github.com/REditorSupport/vscode-R/blob/main/sess/DESCRIPTION")]
]
