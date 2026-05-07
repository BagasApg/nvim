local mason_status, mason = pcall(require, "mason")
local mason_lsp_status, mason_lspconfig = pcall(require, "mason-lspconfig")
local lspconfig_status, lspconfig = pcall(require, "lspconfig")

local cmp_nvim_lsp_status, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

if not mason_status or not mason_lsp_status or not lspconfig_status then
    return
end

if cmp_nvim_lsp_status then
    capabilities = cmp_nvim_lsp.default_capabilities()
end

-- Setup Mason
mason.setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
			package_uninstalled = "✗",
        },
    },
})

-- Setup Mason-LSPConfig
mason_lspconfig.setup({
    ensure_instaled = { "lua_ls", "jdtls",  "html", "cssls", "intelephense", "tailwindcss", "emmet_language_server", "gopls", },
    automatic_installation = true,

    handlers = {
        function(server_name)
            lspconfig[server_name].setup({
                capabilities = capabilities,
            })
        end,

        ["lua_ls"] = function()
            lspconfig.lua_ls.setup({
                cabapabilities = capabilities,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim", "describe", "it" },
                        },
                    },
                },
            })
        end,

        ["jdtls"] = function()
            lspconfig.jdtls.setup({
                capabilities = capabilities,
            })
        end,

        ["intelephense"] = function()
            lspconfig.intelephense.setup({
                capabilities = capabilities,
                settings = {
                    stubs = {
                        "bcmath", "date", "filter", "hash", "iconv", "json", "mbstring", "pcntl", "pcre", "pdo", "pdo_mysql", "reflection", "session", "simplexml", "sockets", "sodium", "standard", "tokenizer", "xml", "xmlwriter", "zip",
                        "wordpress",
                        "laravel",
                    },
                    files = {
                        maxSize = 5000000,
                    },
                },
            })
        end,

        ["emmet_language_server"] = function()
            lspconfig.emmet_language_server.setup({
                capabilities = capabilities,
                filetypes = { "html", "css", "blade", "php" },
                root_dir = function()
                    return vim.fn.getcwd()
                end,
                init_options = {
                    includeLanguages = {
                        blade = "html",
                        php = "html",
                    },
                    showAbbreviationSuggestions = true,
                    showExpandedAbbreviation = "always",
                },
            })
        end,

        ["tailwindcss"] = function()
            lspconfig.tailwindcss.setup({
                capabilities = capabilities,
                filetypes = { "html", "css", "blade", "php" },
            })
        end,

        ["gopls"] = function()
            lspconfig.gopls.setup({
                capabilities = capabilities,
                settings = {
                    gopls = {
                        analyses = {
                            unusedparams = true,
                            shadow = true,
                        },
                        staticcheck = true,
                        gofumpt = true,
                    },
                },
            })
        end,

    },
})


-- Keymap
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        local opts = { buffer = ev.buf }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "<leader>K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ff", vim.lsp.buf.format, opts)

        vim.keymap.set("i", "<C-Space>", vim.lsp.buf.completion, opts)
    end,
})

-- 1. Mengganti Ikon Error (Membutuhkan Nerd Font)
local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end

vim.diagnostic.config({
	virtual_text = {
		prefix = '●',
        source = "if_many",
	},

	signs = true,

	underline = true,
	update_in_insert = false,

	severity_sort = true,
})
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic error" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous error" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next error" })
