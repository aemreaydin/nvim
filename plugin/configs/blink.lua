require("blink.cmp").setup {
    signature = {
        enabled = true,
    },
    fuzzy = { implementation = "prefer_rust" },
    cmdline = {
        completion = {
            menu = {
                auto_show = true,
            },
        },
    },
    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 500,
        },
    },
}
