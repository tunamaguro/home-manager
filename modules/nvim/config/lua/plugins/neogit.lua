require("neogit").setup({
	kind = "tab",

	integrations = {
		telescope = true,
		codediff = true,
		diffview = false,
	},
	diff_viewer = "codediff",

	-- Ctrl+s is reserved for saving files.
	mappings = {
		status = {
			["<c-s>"] = false,
		},
	},
})

vim.keymap.set("n", "<leader>gg", "<cmd>Neogit<cr>", {
	desc = "Open Git status (Neogit)",
})

vim.keymap.set("n", "<leader>gc", "<cmd>Neogit commit<cr>", {
	desc = "Git commit",
})

vim.keymap.set("n", "<leader>gP", "<cmd>Neogit push<cr>", {
	desc = "Git push",
})

vim.keymap.set("n", "<leader>gF", "<cmd>Neogit pull<cr>", {
	desc = "Git pull",
})
