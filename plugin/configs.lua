vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.have_nerd_font = true

local opt = vim.opt

-- opt.foldmethod = "expr"
-- opt.foldexpr = "v:lua:vim.treesitter.foldexpr()"
opt.clipboard = "unnamedplus"
opt.guicursor =
    "n:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,i:ver25-blinkwait700-blinkoff400-blinkon250-Cursor/lCursor"
opt.signcolumn = "yes:1"
opt.termguicolors = true
opt.ignorecase = true
opt.swapfile = false
opt.autoindent = true
opt.expandtab = true
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.shiftround = true
-- opt.listchars = "tab: ,multispace:|   ,eol:󰌑"
opt.list = true
opt.number = true
opt.relativenumber = true
opt.numberwidth = 2
opt.wrap = true
opt.cursorline = true
opt.scrolloff = 8
opt.inccommand = "nosplit"
opt.undodir = vim.fn.stdpath("data") .. "/undodir"
opt.undofile = true
opt.completeopt = { "menuone", "popup", "noinsert" }
opt.winborder = "rounded"
opt.hlsearch = false

vim.cmd.filetype "plugin indent on"

require("catppuccin").setup {
    transparent_background = true,
    integrations = {
        which_key = true,
        noice = true,
        mason = true,
        treesitter = true,
        harpoon = true,
        flash = true,
        native_lsp = {
            enabled = true,
        },
    },
}

vim.cmd.colorscheme "catppuccin-mocha"
