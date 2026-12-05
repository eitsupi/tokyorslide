#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#slide(title: none, header: none, align: left + horizon)[
  #text(size: 1.0em, [今日は])
  #v(0.2em)
  #text(size: 2.6em, weight: "bold", fill: accent, [arf])
  #v(0.2em)
  #text(size: 1.0em, [という名前だけでも覚えて帰ってください])
]

#slide(title: [付録：Rのバージョン切り替え])[
  #shot("/japanr2026/assets/arf-switch.png", height: 9em)
  #v(0.4em)
  #items(
    [`:switch` でrigのRを切り替える],
    [rig project・Pixi環境からの起動にも対応],
  )
]
