-- Memastikan leader key adalah Space sebelum lazy.nvim di-load
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Bootstrap lazy.nvim (Otomatis download manager kalau belum ada)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load settingan dasar
require("core.options")
require("core.keymaps")

-- Load plugins dari folder lua/plugins/
require("lazy").setup("plugins")

vim.opt.clipboard = "unnamedplus"

