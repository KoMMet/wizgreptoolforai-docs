## 文書の中身の検索（wizgreptoolforai）

Excel・Word・PowerPoint・PDF の中身を探すときは、`wizgreptoolforai` を使う（Windows 用。grep や ripgrep は、これらのファイルを読めない）。

- 基本の形: `wizgreptoolforai --keyword '語' --folder 'C:\Docs' --max-results 50 --lang ja`。サブフォルダーも検索する。
- `--max-results` は必ず付ける（1 つのファイルで数万件になることがある。`| head` では切らない）。上限に達したら、`--output files`（一致したファイルの一覧だけ）で確かめてから、`--folder` や `--type excel` などで絞る。
- 部分一致で、大文字と小文字は区別しない。照合は 1 行ごと（Excel は 1 セルごと）。キーワードを増やすときは `--keyword` を繰り返す（既定は AND。`--condition or` で OR）。
- 出力は 1 件 1 行のタブ区切り（ファイルパス、ファイル名、位置、内容）。最初の 3 つのタブで分ける。パスは `--folder` からの相対パス。
- 終了コード: 0 = 見つかった、1 = 見つからなかった（エラーではない）、2 = 引数の誤り、3 = 見つからず、読めないファイルなどがあった。
- 標準エラー出力の「読み取れませんでした: <パス>」は、検索できなかったファイル。終了コードが 0 でも、利用者に伝える。
- 日本語が文字化けしたら `--encoding utf-8` を付ける。Git Bash で `/` で始まるキーワードを渡すときは、コマンドの前に `MSYS_NO_PATHCONV=1` を付ける。
- 正規表現、Excel の数式の検索、拡張子の追加などを使う前に、`wizgreptoolforai --help --lang ja` を読んで確かめる。
