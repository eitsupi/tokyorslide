#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#slide(title: [エージェントからRを使う])[
  #cols(
    [
      #text(weight: "bold", fill: muted, [Rscript])
      #v(0.3em)
      #items(
        [実行ごとにRを起動],
        [オブジェクトは残らない],
      )
    ],
    [
      #text(weight: "bold", fill: accent, [起動中のRセッション])
      #v(0.3em)
      #items(
        [読み込んだデータを再利用],
        [人間と同じセッションを使える],
      )
    ],
  )
]

#slide(title: [arf\#112])[
  #text(size: 0.9em, [Randy Laiさんからの提案（2026-03-10）])
  #v(0.4em)
  #block(inset: (left: 0.8em, y: 0.2em), stroke: (left: 3pt + accent), text(size: 0.9em, [
    vscode-RとRの通信をarfのJSON-RPCで
  ]))
  #v(0.8em)
  #row-table(
    ratio: (0.24fr, 0.76fr),
    key([2026-03-19]), [arf 0.2.5：IPC（実験的）],
    key([2026-03-29]), [arf 0.2.6：headlessモード],
  )
  #refs[#src([eitsupi/arf\#112], "https://github.com/eitsupi/arf/issues/112")]
]

#section-title([IPC・Headless])

#slide(title: [1つのRセッションを共有])[
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.6em,
    node([人間], sub: [ターミナル]),
    node([エディター], sub: [R Interactive、arf.nvim]),
    node([エージェント], sub: [`arf ipc` コマンド]),
  )
  #grid(
    columns: (1fr, 1fr, 1fr),
    darrow(label: [キー入力]), darrow(label: [JSON-RPC]), darrow(label: [JSON-RPC]),
  )
  #node([arf], sub: [Unixソケット / 名前付きパイプ], color: warm)
  #darrow()
  #node([Rセッション], sub: [同じ `.GlobalEnv`])
]

#slide(title: [別のターミナルから送る])[
  #cols(
    shot("/japanr2026/assets/arf-04-ipc.png", height: 11em),
    [
      #set text(size: 0.82em)
      #row-table(
        ratio: (auto, 1fr),
        gutter: 0.9em,
        `arf --with-ipc`, [IPCを有効にして起動],
        `arf headless`, [端末なしで起動],
        `arf ipc send`, [入力として送る#linebreak()（対話中は既定で承認）],
        `arf ipc eval`, [結果をJSONで返す],
      )
    ],
    ratio: (1.15fr, 0.85fr),
    align: horizon,
  )
]

#slide(title: [Jupyterとの違い])[
  #v(0.3em)
  #row-table(
    ratio: (0.2fr, 0.8fr),
    gutter: 1.2em,
    key([Jupyter], color: muted), [カーネルを起動して、フロントエンドから接続],
    key([Jet], color: muted), [既存のJupyterカーネルをCLIやNeovimから使う],
    key([arf]), [人間が使っているRコンソールに後から接続],
  )
  #v(0.8em)
  #items(
    [R側に追加のパッケージは不要],
  )
  #refs[#src([Jupyter messaging], "https://jupyter-client.readthedocs.io/en/stable/messaging.html") · #src([wurli/jet], "https://github.com/wurli/jet")]
]

#slide(title: [IPCで困ったこと])[
  #set text(size: 0.9em)
  #row-table(
    ratio: (0.42fr, 0.58fr),
    gutter: 1.1em,
    key([任意のコード実行], color: ink), [対話への送信は既定で承認#linebreak()silent evalは許可した関数だけ],
    key([`readline()` の入力待ち], color: ink), [headless・silent evalではEOF],
    key([エディターのポーリング], color: ink), [常時接続とイベント通知],
    key([終わらない処理], color: ink), [外から中断、実行時間の上限],
  )
  #v(0.5em)
  #small[IPCは実験的機能]
  #refs[#src([arf docs/ipc.md], "https://github.com/eitsupi/arf/blob/main/docs/ipc.md")]
]

#slide(title: [arf.nvim])[
  #cols(
    shot("/japanr2026/assets/arf-nvim-inline-plot.png", height: 14.5em),
    [
      #text(size: 0.9em, [topazapeさん作のNeovimプラグイン])
      #v(0.4em)
      #items(
        [arfのIPCでRを実行],
        [結果とプロットをコードの下に表示],
      )
    ],
    ratio: (0.95fr, 1.05fr),
    align: horizon,
  )
  #refs[画像：#src([topazape/arf.nvim], "https://github.com/topazape/arf.nvim") (MIT License)]
]

#slide(title: [jgdのE2Eテスト])[
  #grid(
    columns: (1fr, auto, 1fr, auto, 1fr),
    column-gutter: 0.35em,
    align: horizon,
    node([headless arf], sub: [Rでプロット]),
    rarrow,
    node([jgd], sub: [描画命令を送る], color: warm),
    rarrow,
    node([ヘッドレスブラウザー], sub: [描画・リサイズ]),
  )
  #v(1.0em)
  #items(
    [ブラウザをリサイズ → Rでプロット → 再描画を確認],
    [エージェントがRとブラウザの両方を操作できる],
  )
]
