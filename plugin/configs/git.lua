local wk = require "which-key"
wk.add {
    {
        group = "Git",
        "<leader>g",
        { "<leader>gg", "<cmd>LazyGit<CR>", desc = "Open LazyGit" },
    },
}
