vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local flash = require "flash"
local wk = require "which-key"
wk.add {
    {
        group = "Window",
        "<leader>w",
        { "<leader>wr", "<cmd>only<CR>", desc = "[W]indow Close [R]est" },
        { "<leader>wv", "<cmd>vsplit<CR>", desc = "[W]indow [V]ertical Split" },
        { "<leader>wh", "<cmd>split<CR>", desc = "[W]indow [H]orizontal Split" },
    },
}
wk.add {
    {
        "j",
        function()
            return tonumber(vim.api.nvim_get_vvar "count") > 0 and "j" or "gj"
        end,
        expr = true,
        silent = true,
        hidden = true,
    },
    {
        "k",
        function()
            return tonumber(vim.api.nvim_get_vvar "count") > 0 and "k" or "gk"
        end,
        expr = true,
        silent = true,
        hidden = true,
    },
    { "<leader>q", "<cmd>q<CR>", hidden = true },
    { "<C-d>", "<C-d>zz", hidden = true },
    { "<C-u>", "<C-u>zz", hidden = true },
    { "<S-h>", "^", hidden = true, mode = { "n", "o", "x" } },
    { "<S-l>", "g_", hidden = true, mode = { "n", "o", "x" } },
    { "<Esc>", "<C-\\><C-N>", mode = "t" },
    {
        "s",
        function()
            flash.jump()
        end,
        hidden = true,
        mode = { "n", "o", "x" },
    },
    { "<C-h>", "<C-w>h", hidden = true },
    { "<C-l>", "<C-w>l", hidden = true },
    { "<C-k>", "<C-w>k", hidden = true },
    { "<C-j>", "<C-w>j", hidden = true },
    { "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", hidden = true },
    { "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", hidden = true },
    { "<A-j>", "<esc><cmd>m .+1<cr>==gi", hidden = true, mode = "i" },
    { "<A-k>", "<esc><cmd>m .-2<cr>==gi", hidden = true, mode = "i" },
    { "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", hidden = true, mode = "v" },
    {
        "<A-k>",
        ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv",
        hidden = true,
        mode = "v",
    },
    { "<", "<gv", mode = "v" },
    { ">", ">gv", mode = "v" },
}
