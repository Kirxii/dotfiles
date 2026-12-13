vim.cmd("colorscheme catppuccin-mocha")

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.fillchars = { eob = " " }

vim.opt.scroll = 10
vim.opt.scrolloff = 10

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.o.laststatus = 3

vim.diagnostic.config({
	update_in_insert = true,
})
