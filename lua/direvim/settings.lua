vim.opt.clipboard = "unnamedplus"

vim.opt.nu = true
-- vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.opt.colorcolumn = "80"

vim.opt.cursorline = true

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25

-- Set cursor to horizontal underscore in insert mode (20% height, no blinking)
vim.opt.guicursor = "i:hor20-blinkon0-blinkoff0"

-- Underscore cursor in insert mode, block in normal mode
-- vim.opt.guicursor = {
--   'n-v-c:block',          -- Normal/Visual/Command mode: block cursor
--   'i-ci-ve:ver25',        -- Insert mode: vertical bar (optional, replace with 'hor20' for underscore)
--   'r-cr:hor20',           -- Replace mode: horizontal underscore
--   'o:hor50',              -- Operator-pending mode
--   'a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor', -- Blink settings
--   'sm:block-blinkwait175-blinkoff150-blinkon175' -- Showmatch
-- }
