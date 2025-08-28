local snacks = require "Snacks"
local wk = require "which-key"

snacks.setup {
    bigfile = { enabled = true },
    bufdelete = { enabled = true },
}

wk.add {
    {
        group = "Buffer",
        "<leader>b",
        {
            {
                "<leader>bd",
                function()
                    snacks.bufdelete()
                end,
                desc = "[B]uffer [D]elete",
            },
            {
                "<leader>br",
                function()
                    snacks.bufdelete.other()
                end,
                desc = "[B]uffer Delete [R]est",
            },
        },
    },
}
