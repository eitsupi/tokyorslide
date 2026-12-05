#import "@preview/touying:0.8.0": *
#import "../theme.typ": *
#import "../components.typ": *

#slide(title: [エージェントからRを使う])[
  #key([Rscriptでその都度実行], color: muted)
  #block(inset: (left: 0.8em), [追加の質問でも、データの読み込みからやり直すことがある])
  #v(0.4em)
  #key([端末にキー入力を送る], color: muted)
  #block(inset: (left: 0.8em), [計算が終わったか、プロンプトなどから推測])
  #v(0.6em)
  #key([起動中のRにコードを送り、結果と実行状態を受け取りたい])
]

#slide(title: [arf#link("https://github.com/eitsupi/arf/issues/112")[\#112]])[
  #row-table(
    ratio: (0.3fr, 0.7fr),
    gutter: 0.9em,
    key([2026-03-10]), [Randy Laiさんの提案：#linebreak()vscode-Rとの通信をarfのIPCで],
    key([2026-03-19]), [arf 0.2.5：IPC],
    key([2026-03-29]), [arf 0.2.6：headless],
  )
  #refs[#src([eitsupi/arf\#112], "https://github.com/eitsupi/arf/issues/112")]
]

#section-title([IPC・Headless])

#slide(title: [arfのIPCに何を使うか])[
  #cols(
    [
      #key([Jupyterカーネルに接続], color: muted)
      #v(0.3em)
      #items(
        [ZeroMQの5チャネル],
        [接続ファイルに共有鍵],
        [共有鍵でHMAC署名],
      )
    ],
    [
      #key([起動中のarfに接続])
      #v(0.3em)
      #items(
        [ローカル接続1本],
        [JSON-RPCでやり取り],
        [OSのアクセス権を使う],
      )
    ],
  )
  #refs[#src([Jupyter messaging], "https://jupyter-client.readthedocs.io/en/stable/messaging.html") · #src([arf docs/ipc.md], "https://github.com/eitsupi/arf/blob/main/docs/ipc.md")]
]

#slide(title: [1つのRセッションを共有])[
  #set block(spacing: 0.35em)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.0em,
    node([端末で入力]),
    node([外からIPC], sub: [エディター・エージェント]),
  )
  #grid(columns: (1fr, 1fr), darrow(), darrow())
  #node([IPCを有効にしたarf], color: warm)
  #darrow()
  #node([同じRセッション・同じオブジェクト])
]

#slide(title: [別のターミナルから送る])[
  #shot("/japanr2026/assets/arf-04-ipc.png", height: 9.5em)
  #v(0.4em)
  #align(center, [撮影時は承認を省略。#linebreak()`arf ipc eval` なら結果をJSONで返す])
]

#slide(title: [arfでできること：jgdのE2Eテスト])[
  #key([前のプロットを開いたままリサイズ])
  #v(0.3em)
  #items(
    [Rで2枚描く → ブラウザで1枚目に戻る],
    [枠を広げても、1枚目が表示されるか確認],
  )
  #v(0.6em)
  #text(size: 0.9em, [Rは `arf headless` で起動したまま。#linebreak()テストがIPCでRを操作し、その間にブラウザも操作])
  #refs[#src([jgdのテスト], "https://github.com/REditorSupport/jgd/blob/main/tests/plotindex_history_resize_test.ts")]
]

#slide(title: [IPCで困ったこと])[
  #row-table(
    ratio: (0.38fr, 0.62fr),
    gutter: 1.0em,
    key([対話への送信]), [既定で承認],
    key([headlessの入力待ち]), [EOFを返す],
    key([出力の受け取り]), [常時接続・イベント通知],
  )
  #v(0.6em)
  #small[IPCは実験的機能]
  #refs[#src([arf docs/ipc.md], "https://github.com/eitsupi/arf/blob/main/docs/ipc.md")]
]

#slide(title: [arf.nvim])[
  #cols(
    shot("/japanr2026/assets/arf-nvim-plot-crop.png", height: 12em),
    [
      #text([topazapeさん作])
      #v(0.4em)
      #text([コードの下に#linebreak()プロットを表示])
    ],
    ratio: (1.1fr, 0.9fr),
    align: horizon,
  )
  #refs[画像：#src([topazape/arf.nvim], "https://github.com/topazape/arf.nvim") (MIT License)]
]
