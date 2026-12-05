#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#section-title([arf])

#slide(title: [ターミナルのRコンソール])[
  #cols(
    code[
```text
$ R
> x <- c(1, 2,
+        3)
> mean(x)
[1] 2
```
    ],
    items(
      [`+` の行から前の行に戻れない],
      [構文の色分けがない],
    ),
    ratio: (0.42fr, 0.58fr),
    align: horizon,
  )
]

#slide(title: [radian])[
  #text([Randy Laiさん作の「A 21 century R console」])
  #v(0.4em)
  #items(
    [複数行編集・構文ハイライト・補完],
    [Python製],
  )
  #refs[#src([randy3k/radian], "https://github.com/randy3k/radian")]
]

#slide(title: [arf（Alternative R Frontend）])[
  #items(
    [「ArkとNushellを組み合わせたらできるのでは？」#linebreak()と開発開始],
    [配布は実行ファイル1つ（R本体は別途）],
  )
  #v(0.6em)
  #row-table(
    ratio: (0.3fr, 0.7fr),
    gutter: 0.5em,
    align(horizon, [arf 0.7.2]), [#text(size: 1.2em, key([8.8 MB], color: warm)) #small[Linux x86_64] #h(0.6em) #text(size: 1.2em, key([8.0 MB], color: warm)) #small[Windows]],
    align(horizon, [radian 0.8.0]), [#text(size: 1.2em, key([12.2 MB], color: muted)) #small[依存込み（Python本体を除く）]],
  )
  #refs[#src([eitsupi/arf], "https://github.com/eitsupi/arf")]
]

#slide(title: [インストール])[
  #code[
```text
brew install arf                  # macOS / Linux
winget install --id eitsupi.arf   # Windows
```
  ]
  #v(0.6em)
  #text([nixpkgs、conda-forge、Scoop、AURにも])
  #v(0.3em)
  #small[WindowsはR 4.2以降]
  #refs[#src([インストール方法（README）], "https://github.com/eitsupi/arf#installation") · #src([Repology], "https://repology.org/project/arf/versions")]
]

#slide(title: [複数行編集・補完])[
  #shot("/japanr2026/assets/arf-01-crop.png", height: 11.6em)
]

#slide(title: [履歴])[
  #shot("/japanr2026/assets/arf-history-search.png", height: 7.8em)
  #v(0.5em)
  #align(center, [Ctrl+Rで検索、radianの履歴も取り込める])
]

#section-title([開発で困ったこと])

#slide(title: [arfを終了したらNushellのキーが効かない #link("https://github.com/eitsupi/arf/issues/163", text(fill: accent, [\#163]))])[
  #row-table(
    ratio: (0.18fr, 0.82fr),
    gutter: 1.0em,
    key([手がかり]), [`:info` を開いてから終了すると直る],
    key([原因]), [WindowsのVT入力フラグが残る],
    key([修正]), [終了時にVT入力フラグを戻す],
  )
  #refs[修正：#src([arf\#175], "https://github.com/eitsupi/arf/pull/175")]
]

#slide(title: [Windows・Linuxで起きたこと])[
  #row-table(
    ratio: (0.2fr, 0.8fr),
    gutter: 0.9em,
    key([Windows]), [`system()` が返らない #small[(#src([\#117], "https://github.com/eitsupi/arf/pull/117"))]],
    key([Windows]), [`.Platform$GUI` が `"Rgui"` のまま #small[(#src([\#169], "https://github.com/eitsupi/arf/pull/169"))]],
    key([Fedora]), [ヘルプのパスがずれる #small[(#src([\#62], "https://github.com/eitsupi/arf/pull/62"))]],
  )
  #refs[#src([arf CHANGELOG], "https://github.com/eitsupi/arf/blob/main/CHANGELOG.md")]
]

#slide(title: [reedlineとcrossterm])[
  #row-table(
    ratio: (0.32fr, 0.68fr),
    gutter: 0.9em,
    key([reedline]), [#src([PR 8件マージ], "https://github.com/nushell/reedline/pulls?q=is%3Apr+author%3Aeitsupi+is%3Amerged")],
    key([crossterm #src([\#1030], "https://github.com/crossterm-rs/crossterm/pull/1030")]), [未マージ],
  )
  #v(0.6em)
  #small[arfはパッチを当てたcrosstermでビルド]
  #refs[#src([nushell/reedline], "https://github.com/nushell/reedline") · #src([crossterm \#1030], "https://github.com/crossterm-rs/crossterm/pull/1030")]
]
