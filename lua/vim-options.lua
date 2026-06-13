vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")

-- Set basic options
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Show relative numbers
vim.opt.tabstop = 4 -- Tab width
vim.opt.shiftwidth = 4 -- Indent size
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.smartindent = true -- Autoindent
vim.opt.clipboard = "unnamedplus" -- Use system clipboard
vim.opt.mouse = "a" -- Enable mouse
vim.opt.termguicolors = true -- Enable better colors
