-- codediff.nvim: VSCode 風の diff / 変更レビュー
-- diff view 内のキーマップは codediff のデフォルトを使用する (diff view 内で g? で一覧表示)
require("codediff").setup({})

vim.keymap.set("n", "<leader>gv", "<cmd>CodeDiff<cr>", {
	desc = "Review git changes (CodeDiff)",
})

vim.keymap.set("n", "<leader>gh", "<cmd>CodeDiff history %<cr>", {
	desc = "Git history of current file (CodeDiff)",
})

vim.keymap.set("n", "<leader>gH", "<cmd>CodeDiff history<cr>", {
	desc = "Git history (CodeDiff)",
})
