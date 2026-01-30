return {
	-- Color Scheme
	{
		"rebelot/kanagawa.nvim",
		config = function()
			vim.cmd.colorscheme("kanagawa-wave")
			-- vim.cmd.colorscheme("kanagawa-lotus")
		end,
	},
	-- Tree Sitter
	{
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local treesitter = require("nvim-treesitter")
        treesitter.setup({
                  ensure_installed = { "lua", "vim", "vimdoc", "query", "python", "c", "cpp", "markdown", "markdown_inline", "csv", "json" },
                  auto_install = true,
                  highlight = { enable = true },
                  indent = { enable = true },
        })
      end,
		-- "nvim-treesitter/nvim-treesitter",
		-- config = function()
			-- require("nvim-treesitter.configs").setup({ auto_install = true, highlight = { enable = true } })
		-- end,
        -- opts = {
            -- auto_install = true,
            -- highlight = {enable = true}
        -- }

	},
	-- Status Line
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
			},
		},
	},
	-- Notifycations
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
		opts = {},
	},
	-- Key Manager
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons", "echasnovski/mini.icons" },
		opts = {
			delay = 500, -- Sets the delay to 500 milliseconds (0.5 seconds)
		},
	},
	-- Auto Close Bracits
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	-- Undo Tree
	{
		"jiaoshijie/undotree",
		opts = {},
		keys = { { "<leader>u", "<cmd>lua require('undotree').toggle()<cr>" } },
	},
}
