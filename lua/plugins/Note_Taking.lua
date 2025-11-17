return {
	"nvim-neorg/neorg",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		require("neorg").setup({
			load = {
				["core.defaults"] = {},
				["core.concealer"] = {},
				["core.dirman"] = {
					config = {
						workspaces = {
							my_ws = "~/neorg", -- Format: <name_of_workspace> = <path_to_workspace_root>
							my_other_notes = "~/work/notes",
						},
					},
				},
			},
		})
	end,
}
