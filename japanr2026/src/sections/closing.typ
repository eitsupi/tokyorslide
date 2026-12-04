#import "../theme.typ": *
#import "../components.typ": *
#import "../slide-components.typ": *
#import "@preview/touying:0.8.0": *

#slide(title: [まとめ])[
  #v(0.3em)
  #label([開発環境], [RStudio以外のRの開発環境も、いろいろ活発に開発されています])
  #v(0.6em)
  #label([arf], [人間が使うRコンソールであり、エディターやエージェントからも操作できるRの実行環境にもなりつつある])
  #v(0.6em)
  #label([エージェント], [個人では手を出せなかった開発ツール作りに、#linebreak()手を出せるようになった（そして沼にはまる）])
  #sources([#source([eitsupi/arf], "https://github.com/eitsupi/arf") · #source([REditorSupport/vscode-R], "https://github.com/REditorSupport/vscode-R")])
]

#slide(title: none, header: none, footer: none, align: left + horizon)[
  #text(size: 1.2em, [今日は])
  #v(0.3em)
  #text(size: 2.6em, weight: "bold", fill: accent, [arf]) #text(size: 1.6em, [と]) #text(size: 2.6em, weight: "bold", fill: accent, [vscode-R])
  #v(0.3em)
  #text(size: 1.2em, [という名前だけでも覚えて帰ってください])
  #v(1.0em)
  #text(size: 0.8em, fill: muted, [Issue・PR、お待ちしています。])
]
