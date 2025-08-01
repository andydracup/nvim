vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smarttab = true
--vim.opt.list = true
--vim.opt.number = true
vim.opt.cursorline = true
vim.opt.cursorlineopt = "line,number"
vim.opt.mouse = ""
vim.opt.wrap = false

require("config.lazy")

vim.opt.termguicolors = true
vim.opt.background = "dark"
--vim.cmd[[colorscheme tokyonight]]
vim.cmd[[colorscheme catppuccin-mocha]]
vim.cmd[[filetype indent off]]
vim.cmd[[set nobackup]]

vim.api.nvim_create_autocmd( { "BufWritePre" }, {
  pattern = { "*.adoc" },
  command = [[ %s/\s\+$//e ]],
})

vim.opt.spelllang = 'en_us'
vim.opt.spell = true

vim.keymap.set('n', '<leader>q', '<Cmd>quit<Cr>', {desc = 'quit'})
vim.keymap.set('n', '<leader>n', '<Cmd>cn<Cr>', {desc = 'cn'})
vim.keymap.set('n', '<leader>ff', require('fzf-lua').files, {desc = 'fzf-lua files'})
vim.keymap.set('n', '<leader>fg', require('fzf-lua').live_grep, {desc = 'fzf-lua live grep'})
vim.keymap.set('n', '<leader>fb', require('fzf-lua').buffers, {desc = 'fzf-lua buffers'})
vim.keymap.set('n', '<leader>gs', require('fzf-lua').git_status, {desc = 'fzf-lua git status'})
vim.keymap.set('n', '<leader>ts', require('fzf-lua').treesitter, {desc = 'fzf-lua treesitter'})
--
require('fzf-lua').setup({'fzf-vim'})
