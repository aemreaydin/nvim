return {
    cmd = { "clangd", "--background-index", "--clang-tidy" },
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto", "h", "hpp" },
    root_markers = { ".clangd", ".clang-tidy", "compile_commands.json", ".git" },
}
