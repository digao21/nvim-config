-- Info column
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.foldcolumn = "1"

-- Tab
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Window
vim.opt.splitbelow = true

-- Leaders
vim.g.mapleader = "ç"
vim.g.maplocalleader = "\\"

-- Terminal
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]])
vim.keymap.set('n', '<leader>t', '<cmd>split | terminal<cr>')

-- General Remaps
vim.keymap.set('n', 'J', 'j<C-e>')
vim.keymap.set('n', 'K', 'k<C-y>')
vim.keymap.set('n', '<BS>', '<cmd>nohl<cr>')
vim.keymap.set('n', 'Ç', '<C-w>p')

-- Config File
local CONFIG_FILE = vim.fn.stdpath('config') .. "/init.lua"
vim.keymap.set('n', '<leader>c', function() vim.cmd.tabedit(CONFIG_FILE) end)
vim.keymap.set('n', '<leader>r', function() vim.cmd.source(CONFIG_FILE) end)
vim.keymap.set('n', '<leader>s', '<cmd>source %<cr>')

-- Status line
local STATUS_LINE = [[ %f %r%h%=%l / %L, %c%V %P ]]
vim.wo.statusline = STATUS_LINE

vim.api.nvim_create_autocmd("FileType", {
    pattern = "help",
    callback = function ()
        vim.wo.statusline = STATUS_LINE
    end
})

-- Plugins (Lazy Vim)
require("config.lazy")
require("config.log-window")

-- Omnicomplete
-- vim.opt.completeopt = "menu,menuone,noselect"
vim.keymap.set('i', '<C-space>', '<C-x><C-o>')
vim.keymap.set('i', '<C-j>', '<Down>')
vim.keymap.set('i', '<C-k>', '<Up>')

-- LSP
vim.keymap.set('n', '<C-s>', vim.lsp.buf.hover)
vim.keymap.set('n', 'gw', vim.diagnostic.open_float)
vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
vim.keymap.set('n', 'gi', vim.lsp.buf.implementation)
vim.keymap.set('n', ']]', function() vim.diagnostic.jump({count=1}) end, { desc = 'Go to next diagnostic' })
vim.keymap.set('n', '[[', function() vim.diagnostic.jump({count=-1}) end, { desc = 'Go to previous diagnostic' })

vim.lsp.enable("lua-ls")
vim.lsp.enable('ts-ls')
