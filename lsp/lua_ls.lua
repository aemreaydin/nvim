return {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = {
        ".luarc.json",
        ".luarc.jsonc",
        ".luacheckrc",
        ".stylua.toml",
        "stylua.toml",
        "selene.toml",
        "selene.yml",
        ".git",
    },
    settings = {
        Lua = {
            runtime = {
                version = "Lua 5.4",
            },
            completion = {
                enable = true,
            },
            diagnostics = {
                enable = true,
                globals = { "vim" },
            },
            workspace = {
                library = { vim.env.VIMRUNTIME },
                checkThirdParty = false,
            },
            format = {
                enable = true,
                defaultConfig = {
                    -- Enforce double quotes
                    quote_style = "double",
                    -- Consistent indentation
                    indent_type = "Spaces",
                    indent_size = "4",
                    -- Trailing comma for multiline tables
                    trailing_table_separator = "smart",
                    -- Space after commas
                    space_after_table_separator = true,
                    -- Function call parentheses
                    call_parentheses = "remove_table_only",
                    -- Line endings
                    end_of_line = "unix",
                },
            },
        },
    },
}
