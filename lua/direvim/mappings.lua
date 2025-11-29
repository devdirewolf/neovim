vim.g.mapleader = " "

-- vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
-- vim.keymap.set("n", "-", vim.cmd.Ex)
--  :Ex, :Sex, :Vex
--

vim.keymap.set("n", "-", "<cmd>Yazi<CR>", { desc = "Yazi File Manager" })
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle reveal left<CR>", { desc = "Neotree File Explorer" })
vim.keymap.set(
	"n",
	"<leader>`",
	"<cmd>Neotree float filesystem reveal<CR>",
	{ desc = "Neotree File Explorer - Filesystem" }
)
vim.keymap.set("n", "<leader><tab>", "<cmd>Neotree float buffers<CR>", { desc = "Neotree File Explorer - Buffers" })
vim.keymap.set("n", "<leader>gt", "<cmd>Neotree float git_status<CR>", { desc = "Neotree File Explorer - Git Status" })

vim.keymap.set("n", "<C-Left>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-Right>", "<C-w>l", { desc = "Window right" })
vim.keymap.set("n", "<C-Down>", "<C-w>j", { desc = "Window down" })
vim.keymap.set("n", "<C-Up>", "<C-w>k", { desc = "Window up" })

vim.keymap.set("n", "<M-Up>", "5k", { desc = "Move cursor up 5x" })
vim.keymap.set("n", "<M-Down>", "5j", { desc = "Move cursor down 5x" })
vim.keymap.set("n", "<C-A>", "ggVG$", { desc = "Select all" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z") -- Join current line with next line
vim.keymap.set("n", "<C-d>", "<C-d>zz") -- Page down
vim.keymap.set("n", "<C-u>", "<C-u>zz") -- Page up
vim.keymap.set("n", "n", "nzzzv") -- Next search result
vim.keymap.set("n", "N", "Nzzzv") -- Previous search result
vim.keymap.set("n", "=ap", "ma=ap'a") -- Format paragraph

-- In visual mode selected text will be removed, without saving it to registar,
-- then paste previous copied text
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Copy selected text to system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
-- Copy entire line to system clipboard
vim.keymap.set("n", "<leader>Y", [["+Y]])

vim.keymap.set({ "n", "v" }, "<leader>d", '"_d')

-- This is going to get me cancelled
vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- Use conform.format() instead
-- vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

vim.keymap.set("n", "<leader>ee", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>")

vim.keymap.set("n", "<leader>ea", 'oassert.NoError(err, "")<Esc>F";a')

-- Not used
vim.keymap.set("n", "<leader>ef", 'oif err != nil {<CR>}<Esc>Olog.Fatalf("error: %s\\n", err.Error())<Esc>jj')
vim.keymap.set("n", "<leader>el", 'oif err != nil {<CR>}<Esc>O.logger.Error("error", "error", err)<Esc>F.;i')

-- vim.keymap.set("n", "<leader>ca", function()
--     require("cellular-automaton").start_animation("make_it_rain")
-- end)

vim.keymap.set("n", "<leader><leader>", function()
	vim.cmd("so")
end)

vim.keymap.set("n", "<leader>cp", function()
	local full_path = vim.fn.expand("%:p")
	local cwd = vim.fn.getcwd()
	local relative_path = vim.fn.fnamemodify(full_path, ":." .. cwd .. ":.")
	vim.fn.setreg("+", relative_path)
end, { desc = "copy current path" })

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "clear highlight" })

vim.keymap.set("n", "<leader>x", function()
	vim.cmd("bd")
end, { desc = "close buffer" })

vim.keymap.set("n", "]b", function()
	vim.cmd("bnext")
end, { desc = "goto next buffer" })

vim.keymap.set("n", "[b", function()
	vim.cmd("bprevious")
end, { desc = "goto prev buffer" })

-- vim.keymap.set('n', '<leader>/', 'gcc', { desc = 'Toggle Comment' })
-- vim.keymap.set('v', '<leader>/', 'gc', { desc = 'Toggle Comment' })

-- vim.api.nvim_set_keymap('n', '<leader>/', 'gcc', { noremap = true, silent = true, desc = 'Toggle Comment Line' })
-- vim.api.nvim_set_keymap('v', '<leader>/', 'gc', { noremap = true, silent = true, desc = 'Toggle Comment Lines' })
