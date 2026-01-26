local wk = require "which-key"

wk.add {
    {
        group = "File Explorer",
        { "-", "<cmd>Yazi<CR>", desc = "Open File Manager" },
        { "<leader>-", "<cmd>Yazi cwd<CR>", desc = "File Manager (cwd)" },
    },
}
