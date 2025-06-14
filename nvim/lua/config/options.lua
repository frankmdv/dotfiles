local opt = vim.opt
local g = vim.g

g.mapleader = " "
g.maplocalleader = "\\"

opt.number = true
opt.relativenumber = true
opt.expandtab = true
opt.hlsearch = true
opt.incsearch = true
opt.termguicolors = true
opt.wrap = false
opt.showmode = false
opt.tabstop = 2
opt.shiftwidth = 2
opt.clipboard = "unnamedplus"
opt.fillchars:append({ eob = " " })
