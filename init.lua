local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins")
vim.opt.clipboard = "unnamedplus"


-- Basic Settings
vim.opt.number = true
vim.opt.relativenumber = true

-- Colorscheme
vim.cmd("colorscheme tokyonight")

-- Plugins calling
require("config.oil")
require("config.telescope")

