local harpoon = require "harpoon"
local wk = require "which-key"

harpoon:setup {}
wk.add {
    {
        group = "Harpoon",
        {
            "<leader>ha",
            function()
                harpoon:list():add()
            end,
            desc = "[H]arpoon [A]dd",
        },
        {
            "<leader>hl",
            function()
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end,
            desc = "[H]arpoon [L]ist",
        },
        {
            "<leader>1",
            function()
                harpoon:list():select(1)
            end,
            desc = "[H]arpoon [1]st",
        },
        {
            "<leader>2",
            function()
                harpoon:list():select(2)
            end,
            desc = "[H]arpoon [2]nd",
        },
        {
            "<leader>3",
            function()
                harpoon:list():select(3)
            end,
            desc = "[H]arpoon [3]rd",
        },
        {
            "<leader>4",
            function()
                harpoon:list():select(4)
            end,
            desc = "[H]arpoon [4]th",
        },
        {
            "<leader>5",
            function()
                harpoon:list():select(5)
            end,
            desc = "[H]arpoon [5]th",
        },
    },
}
