-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set('i', '<leader>fp', function()
  return vim.fn.expand('%:t')
end, { expr = true, desc = "Insert current filename" })
