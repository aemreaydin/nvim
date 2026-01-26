local harpoon = require "harpoon"
local wk = require "which-key"

harpoon:setup {}

wk.add {
    {
        group = "Harpoon",
        "<leader>h",
        {
            "<leader>ha",
            function()
                harpoon:list():add()
            end,
            desc = "Add File",
        },
        {
            "<leader>hl",
            function()
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end,
            desc = "Open List",
        },
    },
    {
        "<leader>1",
        function()
            harpoon:list():select(1)
        end,
        desc = "Harpoon File 1",
    },
    {
        "<leader>2",
        function()
            harpoon:list():select(2)
        end,
        desc = "Harpoon File 2",
    },
    {
        "<leader>3",
        function()
            harpoon:list():select(3)
        end,
        desc = "Harpoon File 3",
    },
    {
        "<leader>4",
        function()
            harpoon:list():select(4)
        end,
        desc = "Harpoon File 4",
    },
    {
        "<leader>5",
        function()
            harpoon:list():select(5)
        end,
        desc = "Harpoon File 5",
    },
}
