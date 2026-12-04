#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#slide(title: [まとめ])[
  #v(0.4em)
  #items(
    [arf：ターミナルのRコンソール。`arf ipc` で外からも操作],
    [vscode-R：R Interactiveでarfを利用],
  )
  #refs[#src([eitsupi/arf], "https://github.com/eitsupi/arf") · #src([REditorSupport/vscode-R], "https://github.com/REditorSupport/vscode-R")]
]

#slide(title: none, header: none, align: left + horizon)[
  #text(size: 1.2em, [今日は])
  #v(0.2em)
  #text(size: 2.6em, weight: "bold", fill: accent, [arf]) #text(size: 1.4em, [と]) #text(size: 2.6em, weight: "bold", fill: accent, [vscode-R])
  #v(0.2em)
  #text(size: 1.2em, [という名前だけでも覚えて帰ってください])
]
