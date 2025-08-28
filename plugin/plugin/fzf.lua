local wk = require "which-key"
wk.add {
    {
        group = "Find",
        "<leader>f",
        {
            { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "[F]ind [F]iles" },
            { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "[F]ind [G]rep" },
            { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "[F]ind Open [B]uffers" },
            { "<leader>fr", "<cmd>FzfLua lsp_references<CR>", desc = "[F]ind Lsp [R]eferences" },
            { "<leader>fd", "<cmd>FzfLua lsp_definitions<CR>", desc = "[F]ind Lsp [D]efinitions" },
            { "<leader>fs", "<cmd>FzfLua lsp_document_symbols<CR>", desc = "[F]ind Lsp [S]ymbols" },
        },
    },
}
