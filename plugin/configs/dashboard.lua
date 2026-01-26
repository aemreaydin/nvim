require("dashboard").setup {
    theme = "doom",
    hide = {
        statusline = false, -- hide statusline default is true
        tabline = true, -- hide the tabline
        winbar = true, -- hide winbar
    },
    config = {
        vertical_center = true,
        week_header = {
            enable = true,
        },
        center = {
            {
                icon = "  ",
                desc = "Recently Files                          ",
                key = "r",
                action = "FzfLua oldfiles",
                icon_hl = "Title",
                desc_hl = "String",
                key_hl = "Number",
            },
            {
                icon = "  ",
                desc = "Find  File                              ",
                action = "FzfLua files",
                key = "f",
                icon_hl = "Title",
                desc_hl = "String",
                key_hl = "Number",
            },
            {
                icon = "  ",
                desc = "Find Word                              ",
                action = "FzfLua live_grep",
                key = "g",
                icon_hl = "Title",
                desc_hl = "String",
                key_hl = "Number",
            },
        },
        footer = { "🐬 Have A Good Day! " },
    },
}
