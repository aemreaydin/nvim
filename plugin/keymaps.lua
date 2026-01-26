vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local flash = require "flash"
local wk = require "which-key"
wk.add {
    {
        group = "Window",
        "<leader>w",
        { "<leader>wr", "<cmd>only<CR>", desc = "Close Other Windows" },
        { "<leader>wv", "<cmd>vsplit<CR>", desc = "Vertical Split" },
        { "<leader>wh", "<cmd>split<CR>", desc = "Horizontal Split" },
    },
}
wk.add {
    {
        "[e",
        function()
            vim.diagnostic.jump { count = -1, severity = vim.diagnostic.severity.ERROR }
        end,
        desc = "Go to Previous Error",
    },
    {
        "]e",
        function()
            vim.diagnostic.jump { count = 1, severity = vim.diagnostic.severity.ERROR }
        end,
        desc = "Go to Next Error",
    },
    {
        "[w",
        function()
            vim.diagnostic.jump { count = -1, severity = vim.diagnostic.severity.WARN }
        end,
        desc = "Go to Previous Warning",
    },
    {
        "]w",
        function()
            vim.diagnostic.jump { count = 1, severity = vim.diagnostic.severity.WARN }
        end,
        desc = "Go to Next Warning",
    },
    {
        "[d",
        function()
            vim.diagnostic.jump { count = -1 }
        end,
        desc = "Go to Previous Diagnostic",
    },
    {
        "]d",
        function()
            vim.diagnostic.jump { count = 1 }
        end,
        desc = "Go to Next Diagnostic",
    },
}
wk.add {
    { "[", group = "Previous" },
    { "]", group = "Next" },
}
wk.add {
    {
        group = "LSP",
        "<leader>l",
        { "<leader>ld", "<cmd>FzfLua lsp_definitions<CR>", desc = "Go to Definition" },
        { "<leader>lr", "<cmd>FzfLua lsp_references<CR>", desc = "Find References" },
        { "<leader>li", "<cmd>FzfLua lsp_implementations<CR>", desc = "Go to Implementation" },
        { "<leader>lt", "<cmd>FzfLua lsp_typedefs<CR>", desc = "Go to Type Definition" },
        { "<leader>lD", "<cmd>FzfLua lsp_declarations<CR>", desc = "Go to Declaration" },
        { "<leader>la", "<cmd>FzfLua lsp_code_actions<CR>", desc = "Code Action" },
        { "<leader>ln", vim.lsp.buf.rename, desc = "Rename Symbol" },
        { "<leader>ls", "<cmd>FzfLua lsp_document_symbols<CR>", desc = "Document Symbols" },
        { "<leader>lh", vim.lsp.buf.hover, desc = "Hover Documentation" },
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
