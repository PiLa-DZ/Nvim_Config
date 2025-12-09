return {
	"nvim-neo-tree/neo-tree.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "nvim-tree/nvim-web-devicons" },
	vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>"),
	opts = {
		window = {
			width = 25,
			-- auto_expand_width = true
		},
	},
}
