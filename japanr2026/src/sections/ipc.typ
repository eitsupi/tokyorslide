#import "../theme.typ": *
#import "../components.typ": *
#import "../slide-components.typ": *
#import "@preview/touying:0.8.0": *

#slide(title: none, header: none, footer: none, align: left + horizon)[
  #text(size: 0.9em, fill: muted, [そもそも])
  #v(0.6em)
  #big-quote([コードは全部エージェントに書かせているのに、#linebreak()なんで人間が操作するためのRコンソールを作っているんだ？])
]

#slide(title: [エージェントにもRセッションを使わせたい])[
  #two-columns(
    [
      #text(size: 0.9em, weight: "bold", fill: muted, [Rscriptで単発実行])
      #v(0.3em)
      #feature-list(
        [毎回Rを起動してパッケージを読み込み],
        [オブジェクトは実行ごとに消える],
        [人間とは別のR],
      )
    ],
    [
      #text(size: 0.9em, weight: "bold", fill: accent, [状態を持つRセッションに送る])
      #v(0.3em)
      #feature-list(
        [読み込んだデータやモデルが残る],
        [少しずつ試して確かめられる],
        [人間と同じセッションを共有できる],
      )
    ],
    gutter: 1.2em,
  )
  #v(0.7em)
  #note([人間がターミナルで使っているRに、プログラムからも繋がればよい。])
]

#slide(title: [ちょうどその頃、radianの作者から])[
  #text(size: 0.84em, fill: muted, [arf\#112（2026-03-10、Randy Lai氏）])
  #v(0.3em)
  #block(inset: (left: 0.8em, y: 0.3em), stroke: (left: 3pt + accent), text(size: 0.8em, [
    vscode-RとRの間の通信は、場当たり的なサーバーの寄せ集めになっていて保守が大変。#linebreak()
    arfのイベントループの中に軽量なIPCサーバー（JSON-RPC）を置けないか？#linebreak()
    Jupyterプロトコルで包むのは重すぎる。
  ]))
  #v(0.2em)
  #text(size: 0.62em, fill: muted, [（意訳）])
  #v(0.5em)
  #label([2026-03-19], [arf 0.2.5：実験的なIPCサーバー])
  #v(0.25em)
  #label([2026-03-29], [arf 0.2.6：端末なしで起動するheadlessモード])
  #sources([#source([eitsupi/arf\#112], "https://github.com/eitsupi/arf/issues/112")])
]

#section-title([], [arfのIPC・Headlessモード])

#slide(title: [1つのRセッションに、人とプログラムが繋がる])[
  #v(0.2em)
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.6em,
    node([人間], sub: [ターミナルで普通に操作]),
    node([エディター], sub: [vscode-R、arf.nvim]),
    node([コーディングエージェント], sub: [`arf ipc` コマンド]),
  )
  #grid(
    columns: (1fr, 1fr, 1fr),
    align(center, text(size: 0.8em, fill: accent, [↓ キー入力])),
    align(center, text(size: 0.8em, fill: accent, [↓ JSON-RPC])),
    align(center, text(size: 0.8em, fill: accent, [↓ JSON-RPC])),
  )
  #node([arf], sub: [Unixソケット / Windowsの名前付きパイプ。Rの入力待ちループの中で要求を処理], color: warm)
  #down()
  #node([Rセッション（1つ）], sub: [同じ `.GlobalEnv` を共有])
  #v(0.4em)
  #text(size: 0.7em, fill: muted, [`arf --with-ipc` で起動するか、起動後に `:ipc start`。端末がなければ `arf headless`])
]

#slide(title: [別のターミナルからコードを送る])[
  #shot("/japanr2026/assets/arf-04-ipc.png", height: 10.0em)
  #caption([撮影時は `:ipc send-policy allow` で承認を省略している])
  #v(0.2em)
  #code-panel[
```sh
arf --with-ipc          # 最初からIPC付きで起動（起動後なら :ipc start）
arf ipc send 'foo <- "bar"'   # 入力として送る（既定では端末側で承認）
arf ipc eval 'foo'            # 結果をJSONで受け取る（関数は許可制）
```
  ]
]

#slide(title: [Jupyterとどう違うの？])[
  #text(size: 0.84em, [出発点が違う。])
  #v(0.45em)
  #grid(
    columns: (0.22fr, 0.78fr),
    row-gutter: 1.4em,
    column-gutter: 0.6em,
    text(weight: "bold", fill: muted, [Jupyter]),
    text(size: 0.84em, [カーネルを起動し、ノートブックなどのフロントエンドから繋ぐ。#linebreak()Jetは既存のJupyterカーネルを端末やNeovimから使うツール]),
    text(weight: "bold", fill: accent, [arf]),
    text(size: 0.84em, [Rを直接組み込んだコンソール。人間が使っているセッションに#text(fill: warm, [後から])繋ぐ。#linebreak()`arf ipc` で叩けるので、シェルが使えるエージェントならすぐ使える]),
  )
  #v(0.6em)
  #note([arfのIPC自体はR側の追加パッケージ不要。通信はローカルのソケット1本でJSON-RPC。])
  #sources([#source([Jupyter Client docs], "https://jupyter-client.readthedocs.io/en/stable/messaging.html") · #source([wurli/jet], "https://github.com/wurli/jet")])
]

#slide(title: [実用までの試行錯誤])[
  #set text(size: 0.82em)
  #grid(
    columns: (0.47fr, 0.53fr),
    row-gutter: 1.35em,
    column-gutter: 0.8em,
    text(weight: "bold", fill: warm, [人間が入力中に送られてきたら？]), [編集中の行があれば送信を拒否する],
    text(weight: "bold", fill: warm, [ソケットに触れれば何でも実行できる？]), [対話セッションでの見える実行は既定で承認制。#linebreak()結果だけ返す評価は関数呼び出しを許可制に（0.5.0）],
    text(weight: "bold", fill: warm, [`readline()` や `browser()` で固まる]), [headlessや結果だけ返す評価では原則EOFを返す（0.7.0）],
    text(weight: "bold", fill: warm, [エディターが毎回ポーリング]), [常時接続とイベント通知、Rの関数を#linebreak()ハンドラとして公開（0.7.0）],
    text(weight: "bold", fill: warm, [止まらない処理]), [外から中断、実行時間の上限（0.7.0〜0.7.2）],
  )
  #v(0.4em)
  #text(size: 0.9em, fill: muted, [IPC関連はまだ「実験的」扱い。破壊的変更もそれなりにやってます])
  #sources([#source([arf docs/ipc.md], "https://github.com/eitsupi/arf/blob/main/docs/ipc.md")])
]

#slide(title: [使用例：arf.nvim])[
  #two-columns(
    [#box(stroke: 0.8pt + line-color, image("/japanr2026/assets/arf-nvim-inline-plot.png", height: 16.2em))],
    [
      #text(size: 0.84em, [topazapeさんが作ったNeovimプラグイン。])
      #v(0.4em)
      #feature-list(
        [arfのIPCでRを実行],
        [結果やプロットをコードの下にインライン表示],
        [セッションは実行間で維持],
      )
      #v(0.5em)
      #note([作者以外がIPCを使ったものを作ってくれたのが嬉しい。])
    ],
    ratio: (1.25fr, 0.75fr),
    align: horizon,
  )
  #sources([画像出典：#source([topazape/arf.nvim], "https://github.com/topazape/arf.nvim")（MIT License）])
]

#slide(title: [使用例：エージェントにRを触らせる])[
  #grid(
    columns: (1fr, auto, 1.1fr, auto, 1.1fr),
    column-gutter: 0.35em,
    align: horizon,
    node([headless arf], sub: [Rの起動・実行]),
    arrow(),
    node([jgd / vscode-R], sub: [描画や表示], color: warm),
    arrow(),
    node([ヘッドレスブラウザー等], sub: [結果の観測]),
  )
  #v(0.8em)
  #feature-list(
    [jgd（グラフィックデバイス）のE2Eテストやデバッグ],
    [vscode-R自体の開発・動作確認],
    [エージェントが「Rで試してみる」ための手足],
  )
  #v(0.4em)
  #note([エディター連携の相談を機に作ったIPCが、jgdのテストにもそのまま使えた。])
]
