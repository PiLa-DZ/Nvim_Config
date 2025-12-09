return {
	"romgrk/barbar.nvim",
	event = "BufReadPost",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("barbar").setup({
			animation = true,
			tabpages = true,
		})
	end,
}
