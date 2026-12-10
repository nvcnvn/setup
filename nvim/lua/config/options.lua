-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- reload files changed on disk (e.g. by Claude) even when nvim isn't focused
vim.fn.timer_start(1000, function() vim.cmd("silent! checktime") end, { ["repeat"] = -1 })
