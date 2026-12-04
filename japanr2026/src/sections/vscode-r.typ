#import "../theme.typ": *
#import "../components.typ": *
#import "../slide-components.typ": *
#import "@preview/touying:0.8.0": *

#section-title([], [vscode-R])

#slide(title: [vscode-R：VS CodeでRを使うための拡張機能])[
  #two-columns(
    [#box(stroke: 0.8pt + line-color, image("/japanr2026/assets/vscode-r-jgd-jdv.png", height: 16.2em))],
    [
      #feature-list(
        [Rへのコード送信],
        [補完・診断],
        [プロットやデータ、ヘルプの表示],
      )
      #v(0.5em)
      #text(size: 0.7em, fill: muted, [画像はターミナルのarfとつないだ使い方。プロットはjgd、データはjdv（プレリリース版）])
    ],
    ratio: (1.4fr, 0.6fr),
    align: horizon,
  )
  #sources([#source([REditorSupport/vscode-R], "https://github.com/REditorSupport/vscode-R")])
]

#slide(title: [2026年のvscode-R])[
  #text(size: 0.8em, fill: muted, [2.8.6（2025-05）以降、3.0.0がなかなか出なかった。arfと並行して首を突っ込んだ結果……])
  #v(0.35em)
  #set text(size: 0.82em)
  #grid(
    columns: (0.19fr, 0.81fr),
    row-gutter: 1.3em,
    column-gutter: 0.6em,
    text(weight: "bold", fill: accent, [09-27 3.0.0]), [Rパッケージ `sess` で通信を刷新（ソケット / 名前付きパイプ）。jgdに対応],
    text(weight: "bold", fill: accent, [10-15 3.2.0]), [arfを使う #text(fill: warm, [R Interactive]) が実験的機能として登場（Linux/macOS）],
    text(weight: "bold", fill: accent, [11-09 3.4.0]), [jgdなどを専用のライブラリに導入できるように],
    text(weight: "bold", fill: muted, [プレリリース]), [R InteractiveのWindows対応、jdvをデータビューアーに（12/04時点）],
  )
  #v(0.45em)
  #text(size: 0.9em, [その後もリリースを続け、今はメンテナーをやっています。])
  #sources([#source([vscode-R CHANGELOG], "https://github.com/REditorSupport/vscode-R/blob/main/CHANGELOG.md") · #source([Releases], "https://github.com/REditorSupport/vscode-R/releases") · 開発版はMarketplace / Open VSXのプレリリース])
]

#slide(title: [2つの連携方法])[
  #set block(spacing: 0.3em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.0em,
    [
      #text(size: 0.84em, weight: "bold", fill: muted, [従来：ターミナル連携])
      #v(0.15em)
      #node([VS Code], sub: [ターミナルにコードを送る])
      #down()
      #node([ターミナルのR / radian / arf], sub: [人間が操作], color: muted)
      #down()
      #node([`sess`（R内）], sub: [ワークスペースなどを連携], color: muted)
    ],
    [
      #text(size: 0.84em, weight: "bold", fill: accent, [新：R Interactive（3.2.0〜、実験的）])
      #v(0.15em)
      #node([VS CodeのInteractiveウィンドウ], sub: [セル単位で実行、出力を表示])
      #down()
      #node([arf], sub: [IPCでコードの実行を受け付ける], color: warm)
      #down()
      #node([Rセッション], sub: [独立したプロセス。後から再接続できる])
    ],
  )
  #v(0.1em)
  #note([IPCを有効にした既存のarfにも後から接続できる（Windowsはプレリリース）。])
  #sources([#source([R Interactive（ドキュメント）], "https://reditorsupport.github.io/vscode-R/features/r-interactive")])
]

#slide(title: [別々に作った部品が、つながってきた])[
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.6em,
    row-gutter: 0.55em,
    node([rd2qmd], sub: [Rd → Markdown]),
    node([r-documentation-rs], sub: [ヘルプDBを読む]),
    node([jgd], sub: [JSONを出すグラフィックデバイス]),
    grid.cell(colspan: 2, node([arf], sub: [Rコンソール + IPC + Helpブラウザ], color: warm)),
    node([jdv], sub: [データビューアー用のRパッケージ]),
    grid.cell(colspan: 3, node([vscode-R、arf.nvim、コーディングエージェント], sub: [arfを実行環境として使う側], color: accent)),
  )
  #v(0.5em)
  #note([どれも単独で始めたもの。r-polarsのサイト用だったrd2qmdが、今はarfの `:help` で動いている。])
  #sources([#source([grantmcdermott/jgd], "https://github.com/grantmcdermott/jgd") · #source([eitsupi/jdv], "https://github.com/eitsupi/jdv")])
]
