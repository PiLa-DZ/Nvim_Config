return {
	"nvim-neo-tree/neo-tree.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "nvim-tree/nvim-web-devicons" },
	vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>"),
	opts = {
		close_if_last_window = true, -- Close Neo-tree if it is the last window left in the tab
		window = {
			position = "left",
			width = 25,
			auto_expand_width = false,
		},
	},
	-- vim.api.nvim_create_autocmd("VimEnter", {
		-- callback = function()
			-- vim.cmd("Neotree")
		-- end,
	-- }),
}
