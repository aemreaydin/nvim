local wk = require "which-key"
wk.add {
    {
        group = "Find",
        "<leader>f",
        { "<leader>ff", "<cmd>FzfLua files<CR>", desc = "Find Files" },
        { "<leader>fg", "<cmd>FzfLua live_grep<CR>", desc = "Search in Files" },
        { "<leader>fb", "<cmd>FzfLua buffers<CR>", desc = "Find Buffers" },
        { "<leader>fo", "<cmd>FzfLua oldfiles<CR>", desc = "Recent Files" },
    },
}
