local wk = require "which-key"

wk.add {
    {
        group = "Yazi",
        { "-", "<cmd>Yazi<CR>", desc = "Yazi" },
        { "<leader>-", "<cmd>Yazi cwd<CR>", desc = "Yazi Cwd" },
    },
}
