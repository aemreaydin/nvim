local treesitter = require "nvim-treesitter"

vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("dotfiles.pack", { clear = true }),
    callback = function(args)
        local spec = args.data.spec
        if spec and spec.name == "nvim-treesitter" and args.data.kind == "update" then
            vim.schedule(function()
                treesitter.update()
            end)
        end
    end,
})

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("dotfiles.treesitter", { clear = true }),
    callback = function(args)

        local ignored_fts = {
            "prompt",
            "dashboard",
            "blink-cmp-menu",
            "fzf",
            "noice",
        }

        if vim.tbl_contains(ignored_fts, args.match) then
            return
        end

        local ft = vim.bo[args.buf].ft
        local lang = vim.treesitter.language.get_lang(ft)

        if vim.treesitter.highlighter.active[args.buf] then
            return
        end

        if pcall(vim.treesitter.start, args.buf) then
            return
        end

        vim.schedule(function()
            if not lang then
                return
            end

            treesitter.install({ lang }, function(err)
                if err then
                    vim.notify("Could not install Tree-sitter parser for " .. ft .. ". Err:\n" .. err, vim.log.levels.WARN)
                    return
                end

                pcall(vim.treesitter.start, args.buf)
            end)
        end)
    end,
})
