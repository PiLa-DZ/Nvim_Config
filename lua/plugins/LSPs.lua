return {
	{ "williamboman/mason.nvim", opts = {} },
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					"ts_ls",
					-- "html",
					-- "cssls",
					-- "jsonls",
					-- "lua_ls",
					-- "pyright",
				},
			})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
			vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Go to references" })
			vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show documentation/hover" })
			vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			-- -------------------------------------------------------------------------------------------
			local on_attach = function(client, bufnr)
				client.server_capabilities.signatureHelpProvider = false
			end
			vim.lsp.config("ts_ls", { on_attach = on_attach })
			vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Manual Signature Help" })
			-- require("lspconfig").ts_ls.setup({ on_attach = on_attach })
			-- -------------------------------------------------------------------------------------------
		end,
	},
	-- Auto Completion --------------------------------------------------------------------------------
	{
		"saghen/blink.cmp",
		version = "1.*", -- Use a stable version tag
		dependencies = { "rafamadriz/friendly-snippets" },
		opts = {
			keymap = { preset = "super-tab" },
			completion = { documentation = { auto_show = false } },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust_with_warning" },
			enabled = function()
				-- عند بدء التشغيل، إذا كان هذا المتغير مُعطلاً، لن يعمل الإكمال التلقائي.
				-- سنفترض أننا نتحكم به عبر متغير Lua:
				return vim.g.cmp_enabled or false
			end,
			opts_extend = { "sources.default" },
		},
	},
	-- Diagnostics Tools -------------------------------------------------------------------------------
	{
		"folke/trouble.nvim",
		opts = {},
		cmd = "Trouble",
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
			{ "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
			{ "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
			{
				"<leader>cl",
				"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
				desc = "LSP Definitions / references / ... (Trouble)",
			},
			{ "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
			{ "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
		},
	},
	-- More Seport for Lua and noevim commands -------------------------------------------------------------
	{
		{
			"folke/lazydev.nvim",
			ft = "lua", -- only load on lua files
			opts = {
				library = {
					-- See the configuration section for more details
					-- Load luvit types when the `vim.uv` word is found
					{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				},
			},
		},
		{ -- optional cmp completion source for require statements and module annotations
			"hrsh7th/nvim-cmp",
			opts = function(_, opts)
				opts.sources = opts.sources or {}
				table.insert(opts.sources, {
					name = "lazydev",
					group_index = 0, -- set group index to 0 to skip loading LuaLS completions
				})
			end,
		},
		-- { -- optional blink completion source for require statements and module annotations
		-- 	"saghen/blink.cmp",
		-- 	opts = {
		-- 		sources = {
		-- 			default = { "lazydev", "lsp", "path", "snippets", "buffer" },
		-- 			providers = {
		-- 				lazydev = {
		-- 					name = "LazyDev",
		-- 					module = "lazydev.integrations.blink",
		-- 					score_offset = 100,
		-- 				},
		-- 			},
		-- 		},
		-- 	},
		-- },
	},
}
