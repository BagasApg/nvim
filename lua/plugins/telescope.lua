return {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8", -- Direkomendasikan pakai tag stabil
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        require("telescope").setup({})

        local builtin = require("telescope.builtin")
        
        -- Keymaps
        vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Find Files" })
        vim.keymap.set("n", "<C-p>", builtin.git_files, { desc = "Git Files" })
        vim.keymap.set("n", "<leader>ps", builtin.live_grep, { desc = "Search by Grep" }) -- Tambahan buat cari teks
        
        -- Cari kata di bawah kursor (opsi pusing-pusing tadi)
        vim.keymap.set("n", "<leader>pws", function()
            local word = vim.fn.expand("<cword>")
            builtin.grep_string({ search = word })
        end, { desc = "Search word under cursor" })
    end,
}
