#import "../theme.typ": *
#import "../components.typ": *
#import "../slide-components.typ": *
#import "@preview/touying:0.8.0": *

#section-title([], [radianとarf])

#slide(title: [ターミナルで動くRコンソール])[
  #two-columns(
    [
      #text(size: 0.88em, [RStudioの「Console」と同じく、Rに対話的にコマンドを入れるもの。それをターミナルで直接動かす。])
      #v(0.5em)
      #code-panel[
```
$ R
（起動メッセージ）
> x <- c(1, 2,
+        3)
> mean(x)
[1] 2
```
      ]
    ],
    [
      #text(size: 0.84em, weight: "bold", fill: accent, [標準のRコンソールの辛いところ])
      #v(0.3em)
      #feature-list(
        [`+` の行に入ったら前の行に戻れない],
        [複数行をまとめて編集しづらい],
        [構文の色分けもない],
      )
      #v(0.6em)
      #note([VS CodeやNeovimでも、ターミナルのRにコードを送るのが基本。])
    ],
    ratio: (1fr, 1fr),
    gutter: 1.1em,
  )
]

#slide(title: [radian])[
  #text(size: 0.9em, [Randy Lai氏が作った「21世紀のRコンソール」])
  #v(0.5em)
  #feature-list(
    [複数行の編集、構文ハイライト、補完],
    [JuliaのREPLに似た操作感（`;` でシェルモードなど）],
    [vscode-Rと組み合わせて使うのが推奨されていた],
    [Python製なので、使うにはPython環境が必要],
  )
  #v(0.6em)
  #note([自分も長年使っていたが、Pythonへの依存とWindowsでの文字コード問題が気になっていた。])
  #sources([#source([randy3k/radian], "https://github.com/randy3k/radian")])
]

#slide(title: [arf（Alternative R Frontend）])[
  #two-columns(
    [
      #feature-list(
        [「ArkとNushellの実装を参考にすればRustで作れるのでは？」から開始],
        [Rust製のクロスプラットフォームRコンソール],
        [R本体は別途必要。Pythonなどは不要],
        [2026-01-28に最初のコミット、#linebreak()翌日に0.1.0をリリース],
      )
      #v(0.4em)
      #text(size: 0.72em, fill: muted, [最新は0.7.2（2026-11-20）])
    ],
    [#align(center, box(stroke: 0.8pt + line-color, image("/tokyor_121/src/images/arf-1.png", width: 100%)))],
    ratio: (1.05fr, 0.95fr),
    align: horizon,
  )
  #sources([#source([eitsupi/arf], "https://github.com/eitsupi/arf") · #source([Tokyo.R \#121 発表資料], "https://eitsupi.github.io/tokyorslide/tokyor_121/tokyor_121.pdf")])
]

#slide(title: [おかげさまで])[
  #two-columns(
    [
      #text(size: 2.6em, weight: "bold", fill: warm, [411])
      #h(0.2em)
      #text(size: 0.9em, [GitHub Stars])
      #v(0.1em)
      #text(size: 0.62em, fill: muted, [2026-12-04時点])
      #v(0.6em)
      #feature-list(
        [Homebrew core],
        [nixpkgs],
        [conda-forge],
        [winget、Scoop、AUR],
      )
    ],
    [
      #code-panel[
```sh
# macOS / Linux
brew install arf

# Windows
winget install --id eitsupi.arf

# Nix
nix run nixpkgs#arf
```
      ]
    ],
    ratio: (0.9fr, 1.1fr),
    align: horizon,
  )
  #sources([#source([インストール方法（README）], "https://github.com/eitsupi/arf#installation") · #source([Repology: arf], "https://repology.org/project/arf/versions")])
]

#slide(title: [動くまでは数日、使えるまでは数ヶ月])[
  #text(size: 0.84em, [エージェントに書かせると「とりあえず動く」までは一瞬。毎日使えるようにするのが長い。])
  #v(0.45em)
  #set text(size: 0.84em)
  #grid(
    columns: (0.17fr, 0.83fr),
    row-gutter: 1.3em,
    column-gutter: 0.6em,
    text(weight: "bold", fill: accent, [Windows]), [`system()` がハング → R埋め込み時の `CharacterMode` を変更（\#117）],
    text(weight: "bold", fill: accent, [Windows]), [Rが自分をRguiだと思い込み、GUI専用の処理を呼ぶ → `.Platform$GUI` を変更（\#169）],
    text(weight: "bold", fill: accent, [Linux]), [Fedora等で `R.home("doc")` がずれる → Rの起動スクリプトを読んで補正（\#62）],
    text(weight: "bold", fill: accent, [R環境]), [rig、rigのproject、Pixi、PATH… → 「どのRを使うか」の選択機能が必要に],
    text(weight: "bold", fill: accent, [端末]), [Windowsで貼り付けがおかしい → crosstermにパッチ（次ページ）],
  )
  #sources([#source([arf CHANGELOG], "https://github.com/eitsupi/arf/blob/main/CHANGELOG.md")])
]

#slide(title: [上流にも手を入れる])[
  #two-columns(
    [
      #text(size: 0.9em, weight: "bold", fill: accent, [reedline（Nushellの行エディター）])
      #v(0.3em)
      #feature-list(
        [8件のPRがマージ済み],
        [入力待ち中にRのイベント処理を回す仕組み],
        [入力待ちを外から抜ける仕組み#linebreak()（後でIPCに効いてくる）],
        [閉じ括弧の自動挿入、WindowsのCRLF修正など],
      )
    ],
    [
      #text(size: 0.9em, weight: "bold", fill: warm, [crossterm（端末ライブラリ）])
      #v(0.3em)
      #feature-list(
        [WindowsでVT入力を有効にするPR（\#1030）],
        [2026年2月に出して、#text(fill: warm, [まだ開いている])],
        [配布バイナリはパッチ済みのcrosstermでビルド],
      )
    ],
    gutter: 1.2em,
  )
  #v(0.6em)
  #note([なのでWindowsでは `cargo install arf-console` は非推奨です……。])
  #sources([#source([nushell/reedline], "https://github.com/nushell/reedline") · #source([crossterm\#1030], "https://github.com/crossterm-rs/crossterm/pull/1030")])
]

#slide(title: [複数行編集・構文ハイライト・補完])[
  #shot("/japanr2026/assets/arf-01.png", height: 15.2em)
  #v(0.2em)
  #caption([tree-sitterによるハイライト、パッケージ内の関数名の補完。改行しても前の行に戻って編集できる])
]

#slide(title: [履歴とRのバージョン切り替え])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.7em,
    [
      #box(stroke: 0.8pt + line-color, image("/tokyor_121/src/images/arf-3.png", width: 100%))
      #v(0.15em)
      #caption([fish風の自動サジェスト、Ctrl+Rであいまい検索。#linebreak()radianや `.Rhistory` から取り込み可])
    ],
    [
      #box(stroke: 0.8pt + line-color, image("/tokyor_121/src/images/arf-2.png", width: 100%))
      #v(0.15em)
      #caption([`:switch` でrigで入れたRを切り替え。#linebreak()rigのprojectやPixiの環境からも起動できる])
    ],
  )
  #v(0.3em)
  #text(size: 0.72em, fill: muted, [ほかにもreprexモード（AirやArityで整形）、シェルモード、Vi/Emacsキーバインドなど])
]
