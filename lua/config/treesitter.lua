local status, treesitter = pcall(require, "nvim-treesitter.configs")

if not status then
    return
end

local parser_config = require("nvim-treesitter.parsers").get_parser_configs()

require("nvim-treesitter.install").compilers = { "zig" }

treesitter.setup({
    ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "query",
        "java",
        "html",
        "css",
        "javascript",
        "json",
        "markdown",
        "markdown_inline",
        "php",
        "php_only",
        "blade",

        -- Golang
        "go",
        "gomod",
        "gowork",
        "gosum",
    },

    auto_install = true,
    sync_install = false,

    highlight = {
        enable = true,
        addtional_vim_regex_highlighting = false,
    },

    indent = {
        enable = true,
    },
})
