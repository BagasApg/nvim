require("oil").setup({
    columns = { "icon" },
    keymaps = {
        ["<M-h>"] = "actions.select_split",
    },
    view_options = {
        show_hidden = true,
    },
})

-- Open parent directory in current window
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Open parent directory in floating window
vim.keymap.set("n", "<Space>-", require("oil").toggle_float)
