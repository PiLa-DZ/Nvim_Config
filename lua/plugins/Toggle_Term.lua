return {
	"akinsho/toggleterm.nvim",
	opts = { open_mapping = [[;;]], direction = "float" },
	vim.keymap.set("t", ";j", [[<C-\><C-n>]], { desc = "Escape from Terminal Mode" }),
}
