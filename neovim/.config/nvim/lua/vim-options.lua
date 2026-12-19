-- Meta accessors
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set number relativenumber")
vim.cmd("set mouse=")
vim.g.mapleader = " "
--vim.opt.mouse = ""
vim.g.health = { style = 'float' }
vim.keymap.set('n', '<leader>n', ':set number relativenumber!<CR>', { desc = "Toggle relative/ absolute line numbers" })
vim.opt.showmode = false
-- Use the terminal's own 16-colour palette (see colors/terminal.lua) instead of
-- 24-bit colours, so Neovim follows the terminal's light/dark theme.
vim.opt.termguicolors = false
