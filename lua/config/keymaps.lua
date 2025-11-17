-- Shorten function name
local keymap = vim.api.nvim_set_keymap
--Remap space as leader key
local opts = { noremap = true, silent = true }
keymap("", "<Space>", "<Nop>", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = ";"

-- ==================================================================================================
local function close_other_buffers()
	local current_buf = vim.api.nvim_get_current_buf()
	local buffers = vim.fn.getbufinfo({ buflisted = 1 })
	for _, buffer in ipairs(buffers) do
		if buffer.bufnr ~= current_buf then
			pcall(vim.cmd, "bdelete " .. buffer.bufnr)
		end
	end
end
vim.keymap.set("n", ";o", close_other_buffers, { desc = "Close Other Buffers" })
vim.keymap.set("n", ";c", "<Cmd>bdelete<CR>", { desc = "Close Current Buffer" })
-- ==================================================================================================
-- ==================================================================================================
local function toggle_cmp_completion()
	vim.g.cmp_enabled = not vim.g.cmp_enabled
	local status = vim.g.cmp_enabled and "Activated" or "Deactivated"
	vim.notify("CMP Auto-Completion: " .. status, vim.log.levels.INFO, { title = "CMP Toggle" })
	require("cmp").setup.buffer()
end
vim.keymap.set("n", "<leader>xa", toggle_cmp_completion, { desc = "Toggle CMP Auto-Completion" })
-- ==================================================================================================
-- ==================================================================================================
vim.keymap.set("n", "<leader>ll", "<Cmd>Lazy<CR>", { desc = "Lazy" })
vim.keymap.set("n", "<leader>lu", "<Cmd>Lazy update<CR>", { desc = "Lazy Update" })
vim.keymap.set("n", "<leader>lm", "<Cmd>Mason<CR>", { desc = "Mason" })
-- ==================================================================================================

--
-- Modes
--   normal_mode = "n",
--   insert_mode = "i",
--   visual_mode = "v",
--   visual_block_mode = "x",
--   term_mode = "t",
--   command_mode = "c",

-- Normal --
-- Better window navigation
keymap("n", "<C-h>", "<C-w>h", opts)
keymap("n", "<C-j>", "<C-w>j", opts)
keymap("n", "<C-k>", "<C-w>k", opts)
keymap("n", "<C-l>", "<C-w>l", opts)

-- Resize with arrows
keymap("n", "<C-Up>", ":resize +2<CR>", opts)
keymap("n", "<C-Down>", ":resize -2<CR>", opts)
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Navigate buffers
keymap("n", ";l", "<Cmd>bnext<CR>", { noremap = true, silent = true, desc = "Go to Next Buffer" })
keymap("n", ";h", ":bprevious<CR>", { noremap = true, silent = true, desc = "Go to Prev Buffer" })

-- Insert --
-- Press jk fast to enter
keymap("i", ";j", "<ESC>", opts)

-- Visual --
-- Stay in indent mode
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Visual Block --
-- Move text up and down
keymap("x", "J", ":move '>+1<CR>gv-gv", opts)
keymap("x", "K", ":move '<-2<CR>gv-gv", opts)

-- Terminal --
-- Better terminal navigation
local term_opts = { silent = true }
keymap("t", "<C-h>", "<C-\\><C-N><C-w>h", term_opts)
keymap("t", "<C-j>", "<C-\\><C-N><C-w>j", term_opts)
keymap("t", "<C-k>", "<C-\\><C-N><C-w>k", term_opts)
keymap("t", "<C-l>", "<C-\\><C-N><C-w>l", term_opts)
