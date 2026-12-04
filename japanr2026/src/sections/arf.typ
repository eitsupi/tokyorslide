#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#section-title([arf])

#slide(title: [ターミナルのRコンソール])[
  #cols(
    [
      #code[
```
$ R
> x <- c(1, 2,
+        3)
> mean(x)
[1] 2
```
      ]
    ],
    [
      #text(size: 0.9em, weight: "bold", [標準のRコンソールの不満])
      #v(0.2em)
      #items(
        [`+` の行から前の行に戻れない],
        [複数行をまとめて編集できない],
        [構文ハイライトなし],
      )
    ],
    align: horizon,
  )
]

#slide(title: [radian])[
  #text(size: 0.9em, [Randy Laiさん作の「A 21 century R console」])
  #v(0.4em)
  #items(
    [複数行の編集、構文ハイライト、補完],
    [JuliaのREPL風の操作感],
    [Python製],
  )
  #refs[#src([randy3k/radian], "https://github.com/randy3k/radian")]
]

#slide(title: [arf（Alternative R Frontend）])[
  #cols(
    [
      #items(
        [Rust製のRコンソール],
        [Linux、macOS、Windows],
        [既存のRを使う（WindowsはR 4.2以降）],
        [初コミットは2026-01-28、翌日に0.1.0],
      )
      #v(0.5em)
      #small[参考：Ark、Nushell]
    ],
    shot("/tokyor_121/src/images/arf-1.png", height: 8.5em),
    ratio: (1.1fr, 0.9fr),
    align: horizon,
  )
  #refs[#src([eitsupi/arf], "https://github.com/eitsupi/arf") · #src([Tokyo.R \#121の資料], "https://eitsupi.github.io/tokyorslide/tokyor_121/tokyor_121.pdf")]
]

#slide(title: [インストール])[
  #cols(
    [
      #code[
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
    [
      #items(
        [Homebrew core],
        [nixpkgs],
        [conda-forge],
        [winget、Scoop、AUR],
      )
      #v(0.6em)
      #text(size: 0.9em, [GitHub Stars：#key([411], color: warm)]) #small[（12/4時点）]
    ],
    ratio: (1.1fr, 0.9fr),
    align: horizon,
  )
  #refs[#src([インストール方法（README）], "https://github.com/eitsupi/arf#installation") · #src([Repology], "https://repology.org/project/arf/versions")]
]

#slide(title: [環境ごとの問題])[
  #row-table(
    ratio: (0.2fr, 0.8fr),
    key([Windows]), [`system()` が固まる #small[(\#117)]],
    key([Windows]), [`.Platform$GUI` が `"Rgui"` になる #small[(\#169)]],
    key([Linux]), [Fedoraなどで `R.home("doc")` がずれる #small[(\#62)]],
    key([R環境]), [rig、rig project、Pixi、PATH……どのRを使う？],
    key([端末]), [Windowsで複数行の貼り付けがおかしい],
  )
  #refs[#src([arf CHANGELOG], "https://github.com/eitsupi/arf/blob/main/CHANGELOG.md")]
]

#slide(title: [上流への貢献])[
  #cols(
    [
      #text(weight: "bold", [reedline])
      #small[（Nushellの行エディター）]
      #v(0.3em)
      #items(
        [PR 8件マージ],
        [入力待ち中にRのイベントを処理],
        [入力待ちを外から中断],
        [閉じ括弧の自動挿入],
      )
    ],
    [
      #text(weight: "bold", [crossterm])
      #small[（端末ライブラリ）]
      #v(0.3em)
      #items(
        [WindowsのVT入力対応 #small[(\#1030)]],
        [2026年2月から未マージ],
        [arfはパッチを当ててビルド],
      )
    ],
  )
  #refs[#src([nushell/reedline], "https://github.com/nushell/reedline") · #src([crossterm \#1030], "https://github.com/crossterm-rs/crossterm/pull/1030")]
]

#slide(title: [複数行編集・ハイライト・補完])[
  #shot("/japanr2026/assets/arf-01.png", height: 15.5em)
]

#slide(title: [履歴])[
  #cols(
    shot("/tokyor_121/src/images/arf-3.png", height: 9.5em),
    [
      #items(
        [fish風の自動サジェスト],
        [Ctrl+Rであいまい検索],
        [radianや `.Rhistory` から取り込み],
      )
    ],
    ratio: (1fr, 1fr),
    align: horizon,
  )
]

#slide(title: [Rのバージョン切り替え])[
  #cols(
    shot("/tokyor_121/src/images/arf-2.png", height: 9.5em),
    [
      #items(
        [`:switch` でrigのRを切り替え],
        [rig projectやPixiの環境から起動],
      )
    ],
    ratio: (1fr, 1fr),
    align: horizon,
  )
]
