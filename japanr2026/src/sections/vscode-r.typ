#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#section-title([vscode-R])

#slide(title: [ターミナルのarfと連携])[
  #cols(
    shot("/japanr2026/assets/vscode-r-jgd-jdv.png", height: 13.5em),
    [
      #text(size: 0.9em, [VS CodeでRを使うための拡張機能])
      #v(0.4em)
      #items(
        [Rへのコード送信],
        [補完・診断],
        [プロットやデータの表示
          #sub-items(
            [プロット：jgd],
            [データ：jdv（拡張のプレリリース）],
          )],
      )
    ],
    ratio: (1.1fr, 0.9fr),
    align: horizon,
  )
  #refs[#src([REditorSupport/vscode-R], "https://github.com/REditorSupport/vscode-R")]
]

#slide(title: [2026年のvscode-R])[
  #row-table(
    ratio: (0.22fr, 0.78fr),
    key([3.0.0 #small[9/27]]), [`sess` パッケージで通信を作り直し、jgd対応],
    key([3.2.0 #small[10/15]]), [arfを使うR Interactive（実験的、Linux/macOS）],
    key([3.4.0 #small[11/9]]), [jgdなどを専用ライブラリに入れられるように],
    key([プレリリース], color: muted), [R InteractiveのWindows対応、jdv],
  )
  #refs[#src([CHANGELOG], "https://github.com/REditorSupport/vscode-R/blob/main/CHANGELOG.md") · #src([Releases], "https://github.com/REditorSupport/vscode-R/releases")]
]

#slide(title: [Rとのつなぎ方])[
  #set block(spacing: 0.3em)
  #cols(
    [
      #text(size: 0.9em, weight: "bold", fill: muted, [ターミナル連携])
      #v(0.2em)
      #node([VS Code], sub: [ターミナルにコードを送る], color: muted)
      #darrow()
      #node([R / radian / arf], sub: [Rの中の `sess` がワークスペースを返す], color: muted)
    ],
    [
      #text(size: 0.9em, weight: "bold", fill: accent, [R Interactive（3.2.0〜、実験的）])
      #v(0.2em)
      #node([VS Code], sub: [Interactiveウィンドウ])
      #darrow()
      #node([arf], sub: [別プロセスなので再接続できる], color: warm)
    ],
  )
  #v(0.5em)
  #small[IPCを有効にした既存のarfにも接続できる（Windowsはプレリリース）]
  #refs[#src([R Interactiveのドキュメント], "https://reditorsupport.github.io/vscode-R/features/r-interactive")]
]

#slide(title: [ツール間のつながり])[
  #grid(
    columns: (0.42fr, auto, 0.58fr),
    row-gutter: 1.2em,
    column-gutter: 0.7em,
    align: horizon,
    key([rd2qmd、r-documentation-rs]), rarrow, [arfのHelpブラウザ],
    key([arfのIPC・headless]), rarrow, [vscode-RのR Interactive、arf.nvim],
    key([arfのheadless]), rarrow, [jgdのE2Eテスト],
    key([jgd、jdv]), rarrow, [vscode-Rのプロット・データ表示],
  )
  #refs[#src([grantmcdermott/jgd], "https://github.com/grantmcdermott/jgd") · #src([eitsupi/jdv], "https://github.com/eitsupi/jdv")]
]
