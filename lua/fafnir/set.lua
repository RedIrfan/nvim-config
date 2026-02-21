vim.opt.nu=true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.wrap = false 

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true
vim.api.nvim_set_hl(0, 'LineNrAbove', { fg='#606084', bold=true })
vim.api.nvim_set_hl(0, 'LineNr', { fg='white', bold=true })
vim.api.nvim_set_hl(0, 'LineNrBelow', { fg='#846080', bold=true })

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname.append = "@-@"

vim.opt.updatetime = 50

vim.opt.colorcolumn = "80"

vim.g.mapleader = " "

-- lsp
vim.cmd("set completeopt+=noselect")
