local wk = require "which-key"
local miniBufRemove = require "mini.bufremove"

miniBufRemove.setup {}

wk.add {
    {
        group = "Buffer",
        "<leader>b",
        {
            {
                "<leader>bd",
                function()
                    miniBufRemove.delete()
                end,
                desc = "[B]uffer [D]elete",
            },
        },
    },
}

require("mini.pairs").setup {}
require("mini.surround").setup {
    mappings = {
        add = "gsa",
        delete = "gsd",
        find = "gsf",
        find_left = "gsF",
        highlight = "gsh",
        replace = "gsr",
        update_n_lines = "gsn",
        suffix_last = "l",
        suffix_next = "n",
    },
}
