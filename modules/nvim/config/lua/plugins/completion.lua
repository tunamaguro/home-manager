-- blink.cmp による補完
-- LSP capabilities は blink.cmp の plugin/blink-cmp.lua が
-- vim.lsp.config("*", ...) で自動的に登録するため、ここでは設定不要。
require("blink.cmp").setup({
	keymap = {
		-- <Tab>: 候補を確定 / snippet の次の placeholder へ
		-- <S-Tab>: snippet の前の placeholder へ
		-- <C-n>/<C-p>, <Up>/<Down>: 候補移動
		-- <C-Space>: 補完を手動表示 / ドキュメント表示切替
		-- <C-e>: 補完を閉じる
		-- <C-b>/<C-f>: ドキュメントをスクロール
		-- <C-k>: signature help の表示切替
		preset = "super-tab",
	},

	completion = {
		list = {
			selection = {
				-- 先頭候補を選択状態にしておき、<Tab> 一発で確定できるようにする
				preselect = true,
				-- 候補を移動しただけではバッファに挿入しない (VSCode と同じ挙動)
				auto_insert = false,
			},
		},
		documentation = {
			-- 選択中の候補のドキュメントを自動で横に表示する
			auto_show = true,
			auto_show_delay_ms = 200,
		},
	},

	-- 関数の引数入力中に signature help を自動表示する
	signature = {
		enabled = true,
	},
})
