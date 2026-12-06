# Neovim keymaps

このディレクトリの Neovim 設定で使用するキーマップの一覧です。

- `<leader>`: `Space`
- `<localleader>`: `\`
- `N`: Normal mode
- `I`: Insert mode
- `V`: Visual mode
- `S`: Select mode
- `T`: Terminal mode

`Custom` はこの設定で明示的に追加しているキーマップ、`Nvim default` は Neovim 0.12 が提供する標準キーマップです。

## Basic

| Mode | Key         | Action                     | Source |
| ---- | ----------- | -------------------------- | ------ |
| I    | `jk`        | Insert mode を終了         | Custom |
| N    | `<C-s>`     | ファイルを保存 (`:update`) | Custom |
| N    | `<leader>q` | 現在の window を閉じる     | Custom |
| N    | `<leader>Q` | Neovim を終了              | Custom |

## File explorer / Neo-tree

| Mode | Key            | Action                                                                | Source       |
| ---- | -------------- | --------------------------------------------------------------------- | ------------ |
| N    | `<leader>e`    | Neo-tree を開閉                                                       | Custom       |
| N    | `<leader>E`    | 現在のファイルを Neo-tree 上で表示                                    | Custom       |
| N    | `<leader>n`    | Neo-tree にフォーカス                                                 | Custom       |
| N    | `<C-w>p`       | 直前の window に戻る。Neo-tree から編集 window に戻る場合にも使用可能 | Nvim default |
| N    | `<C-w>h/j/k/l` | 左 / 下 / 上 / 右の window に移動                                     | Nvim default |

Neo-tree 内部のファイル操作には Neo-tree 自身のデフォルトキーマップを使用します。

## Buffers

| Mode | Key          | Action                     | Source |
| ---- | ------------ | -------------------------- | ------ |
| N    | `[b`         | 前の buffer                | Custom |
| N    | `]b`         | 次の buffer                | Custom |
| N    | `<leader>bd` | 現在の buffer を削除       | Custom |
| N    | `<leader>fb` | Telescope で buffer を検索 | Custom |

## Find / Telescope

| Mode | Key          | Action                         | Source |
| ---- | ------------ | ------------------------------ | ------ |
| N    | `<leader>ff` | ファイル検索                   | Custom |
| N    | `<leader>fg` | Live grep                      | Custom |
| N    | `<leader>fb` | Buffer 検索                    | Custom |
| N    | `<leader>fr` | 最近開いたファイルを検索       | Custom |
| N    | `<leader>fs` | 現在の document symbols を検索 | Custom |
| N    | `<leader>fS` | Workspace symbols を検索       | Custom |
| N    | `<leader>fd` | Diagnostics を検索             | Custom |
| N    | `<leader>fq` | Quickfix items を検索          | Custom |

### Telescope picker 内

| Mode | Key     | Action   | Source |
| ---- | ------- | -------- | ------ |
| I    | `<C-j>` | 次の候補 | Custom |
| I    | `<C-k>` | 前の候補 | Custom |

## Git

### Hunk navigation

| Mode | Key  | Action        | Source |
| ---- | ---- | ------------- | ------ |
| N    | `]h` | 次の Git hunk | Custom |
| N    | `[h` | 前の Git hunk | Custom |

### Hunk preview / diff

| Mode | Key          | Action                         | Source |
| ---- | ------------ | ------------------------------ | ------ |
| N    | `<leader>gp` | Hunk を preview                | Custom |
| N    | `<leader>gi` | Hunk を inline preview         | Custom |
| N    | `<leader>gd` | 現在のファイルを diff 表示     | Custom |
| N    | `<leader>gs` | Telescope で変更ファイルを表示 | Custom |

### Stage / reset

| Mode | Key          | Action                       | Source |
| ---- | ------------ | ---------------------------- | ------ |
| N    | `<leader>gS` | 現在の hunk を stage         | Custom |
| V    | `<leader>gS` | 選択範囲の hunk を stage     | Custom |
| N    | `<leader>gR` | 現在の hunk を reset         | Custom |
| V    | `<leader>gR` | 選択範囲の hunk を reset     | Custom |
| N    | `<leader>gu` | 直前の hunk stage を取り消す | Custom |
| N    | `<leader>gA` | Buffer 全体を stage          | Custom |
| N    | `<leader>gX` | Buffer 全体を reset          | Custom |
| N    | `<leader>gq` | Git hunks を quickfix に送る | Custom |

### Blame

| Mode | Key          | Action                                  | Source |
| ---- | ------------ | --------------------------------------- | ------ |
| N    | `<leader>gb` | 現在行の blame を表示                   | Custom |
| N    | `<leader>gB` | Current line blame の常時表示を切り替え | Custom |

### CodeDiff (変更レビュー)

[codediff.nvim](https://github.com/esmuellert/codediff.nvim) で VSCode 風の side-by-side diff を新しい tab に開きます。

| Mode | Key          | Action                                       | Source |
| ---- | ------------ | -------------------------------------------- | ------ |
| N    | `<leader>gv` | 変更ファイル一覧と diff を開く (`:CodeDiff`) | Custom |
| N    | `<leader>gh` | 現在のファイルの commit 履歴を開く           | Custom |
| N    | `<leader>gH` | リポジトリの commit 履歴を開く               | Custom |

CodeDiff の tab 内では codediff.nvim のデフォルトキーマップを使います (`g?` で一覧表示)。

| Key                         | Action                                        |
| --------------------------- | --------------------------------------------- |
| `q`                         | CodeDiff の tab を閉じる                      |
| `<CR>`                      | Explorer で選択したファイルの diff を開く     |
| `]c` / `[c`                 | 次 / 前の変更箇所                             |
| `]f` / `[f`                 | 次 / 前のファイル                             |
| `-`                         | ファイルを stage / unstage                    |
| `<leader>hs` / `<leader>hu` | カーソル位置の hunk を stage / unstage        |
| `<leader>hr`                | カーソル位置の hunk を破棄                    |
| `S` / `U` / `X`             | Explorer で全 stage / 全 unstage / 変更を破棄 |
| `t`                         | side-by-side と inline を切り替え             |
| `gc`                        | 変更のない部分を折りたたむ                    |
| `<leader>e` / `<leader>b`   | Explorer にフォーカス / Explorer の表示切替   |
| `gf`                        | 現在のファイルを元の tab で開く               |

よく使うコマンド:

- `:CodeDiff main`: `main` と working tree を比較
- `:CodeDiff main...`: `main` から分岐して以降の変更を表示
- `:CodeDiff --staged`: stage 済みの変更だけを表示
- `:CodeDiff pr 123`: PR を checkout せずにレビュー
- `:CodeDiff file HEAD`: 現在のファイルを `HEAD` と比較

### Neogit (Git 操作)

[Neogit](https://github.com/NeogitOrg/neogit) で status / stage / commit / push / pull を操作します。外部 diff viewer には CodeDiff、候補選択には Telescope を使用します。

| Mode | Key          | Action                   | Source |
| ---- | ------------ | ------------------------ | ------ |
| N    | `<leader>gg` | Git status を開く        | Custom |
| N    | `<leader>gc` | Commit popup を開く       | Custom |
| N    | `<leader>gP` | Push popup を開く         | Custom |
| N    | `<leader>gF` | Pull popup を開く         | Custom |

Neogit の status buffer 内では以下の標準キーマップを使用します。

| Key       | Action                 |
| --------- | ---------------------- |
| `s`       | Stage                  |
| `u`       | Unstage                |
| `S`       | Unstaged changes を stage |
| `<C-s>`   | 全ファイルを stage     |
| `<Tab>`   | Section / diff を展開・折り畳み |
| `c`       | Commit popup を開く    |
| `?`       | Help popup を開く      |

Neogit の status buffer では buffer-local な `<C-s>` (全ファイルの stage) が、Normal mode のグローバルな保存キーマップより優先されます。通常の編集 buffer では `<C-s>` で保存します。

Commit の手順:

1. CodeDiff または Neogit で対象の変更を stage
1. `<leader>gc` で commit popup を開き、`c` で commit message の編集を開始
1. Message を入力し、`<C-c><C-c>` で commit を確定 (`<C-c><C-k>` で中止)

## LSP

### Definition / navigation

| Mode | Key     | Action                                      | Source       |
| ---- | ------- | ------------------------------------------- | ------------ |
| N    | `gd`    | Definition へ移動                           | Custom       |
| N    | `gD`    | Declaration へ移動                          | Custom       |
| N    | `<C-]>` | LSP の `tagfunc` を使って definition へ移動 | Nvim default |
| N    | `gri`   | Implementation へ移動                       | Nvim default |
| N    | `grr`   | References を表示                           | Nvim default |
| N    | `grt`   | Type definition へ移動                      | Nvim default |
| N    | `gO`    | Document symbols を表示                     | Nvim default |

### Refactor / information

| Mode  | Key     | Action              | Source       |
| ----- | ------- | ------------------- | ------------ |
| N / V | `gra`   | Code action         | Nvim default |
| N     | `grn`   | Rename              | Nvim default |
| N     | `grx`   | Code lens を実行    | Nvim default |
| N     | `K`     | Hover documentation | Nvim default |
| I     | `<C-s>` | Signature help      | Nvim default |

### Format / diagnostics

| Mode | Key          | Action                                             | Source       |
| ---- | ------------ | -------------------------------------------------- | ------------ |
| N    | `<leader>lf` | 現在の buffer を LSP formatter で format           | Custom       |
| N    | `<leader>lq` | Diagnostics を quickfix に送る                     | Custom       |
| N    | `]d`         | 次の diagnostic                                    | Nvim default |
| N    | `[d`         | 前の diagnostic                                    | Nvim default |
| N    | `]D`         | 最後の diagnostic                                  | Nvim default |
| N    | `[D`         | 最初の diagnostic                                  | Nvim default |
| N    | `<C-w>d`     | Cursor 位置の diagnostic を floating window で表示 | Nvim default |

LSP server が formatting をサポートしている場合、保存時にも自動で format します。

## Completion / snippets

補完には [blink.cmp](https://github.com/Saghen/blink.cmp) を使用します (keymap preset: `super-tab`)。入力に応じて自動で候補を表示し、先頭候補が選択された状態になります。候補を移動しただけではバッファに挿入されず、`<Tab>` で確定します。選択中の候補のドキュメントと、関数引数入力中の signature help は自動で表示されます。

| Mode | Key               | Action                                                        | Source    |
| ---- | ----------------- | ------------------------------------------------------------- | --------- |
| I    | `<Tab>`           | 候補を確定。Snippet が active の場合は次の placeholder へ移動 | blink.cmp |
| I    | `<S-Tab>`         | Snippet の前の placeholder へ移動                             | blink.cmp |
| I    | `<C-n>` / `<C-p>` | 次 / 前の候補                                                 | blink.cmp |
| I    | `<Down>` / `<Up>` | 次 / 前の候補                                                 | blink.cmp |
| I    | `<C-Space>`       | 補完を手動表示 / ドキュメント表示の切替                       | blink.cmp |
| I    | `<C-e>`           | 補完を閉じる                                                  | blink.cmp |
| I    | `<C-b>` / `<C-f>` | ドキュメントを上 / 下にスクロール                             | blink.cmp |
| I    | `<C-k>`           | Signature help の表示切替                                     | blink.cmp |

補完ソースは LSP / path / snippets で、LSP と path が候補を返さない場合のみ buffer 内の単語を候補にします。LSP capabilities は blink.cmp が自動で登録します。

## Diagnostics display

- カーソル行以外の diagnostic は行末に virtual text で短く表示
- カーソル行の diagnostic はメッセージ全文を行の下に virtual lines で展開

| Mode | Key          | Action                                              | Source |
| ---- | ------------ | --------------------------------------------------- | ------ |
| N    | `<leader>fd` | Telescope で開いている buffer の diagnostics を検索 | Custom |

## Terminal / ToggleTerm

すべての ToggleTerm terminal は floating window で表示します。永続 terminal は window を閉じても shell process と terminal buffer を保持し、同じキーで再表示できます。

| Mode  | Key                        | Action                                | Source       |
| ----- | -------------------------- | ------------------------------------- | ------------ |
| N / T | `<leader>t1`〜`<leader>t9` | 永続 terminal 1〜9 を開閉             | Custom       |
| N / T | `<leader>tt`               | 一時 terminal を開閉                  | Custom       |
| T     | `jk`                       | Terminal mode から Normal mode に移動 | Custom       |
| T     | `<C-\><C-n>`               | Terminal mode から Normal mode に移動 | Nvim default |

### Persistent terminals

`<leader>t1`〜`<leader>t9` はそれぞれ独立した terminal session です。float を閉じても shell process は終了しないため、実行中の command や shell の状態を保持したまま再表示できます。

### Temporary terminal

`<leader>tt` は一時的な terminal を作成します。float を閉じると terminal buffer と shell process を破棄するため、次に `<leader>tt` を押したときは新しい terminal session が作成されます。

Terminal 内で shell process 自体が終了した場合も `close_on_exit = true` により float を閉じます。

## Which-key

| Mode | Key          | Action                      | Source |
| ---- | ------------ | --------------------------- | ------ |
| N    | `<leader>?`  | Leader keymaps を表示       | Custom |
| N    | `<leader>b?` | Buffer-local keymaps を表示 | Custom |

Which-key では以下の prefix をグループ化しています。

| Prefix      | Group    |
| ----------- | -------- |
| `<leader>b` | Buffer   |
| `<leader>f` | Find     |
| `<leader>g` | Git      |
| `<leader>l` | LSP      |
| `<leader>t` | Terminal |

## Useful workflows

### Neo-tree と編集 window の往復

1. `<leader>n` で Neo-tree にフォーカス
1. `<C-w>p` で直前の編集 window に戻る

### Diagnostics を一覧から探す

1. `<leader>lq` で diagnostics を quickfix に送る
1. `<leader>fq` で Telescope から quickfix を検索

### Git hunks を一覧から探す

1. `<leader>gq` で hunks を quickfix に送る
1. `<leader>fq` で Telescope から quickfix を検索
