-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Disable arrow keys for basic traversal in normal and visual modes
for _, key in ipairs({ "<Up>", "<Down>", "<Left>", "<Right>" }) do
  vim.keymap.set({ "n", "x" }, key, "<Nop>", { silent = true })
end

-- Remove CRLF (^M) line endings in the current file
vim.keymap.set("n", "<leader>cv", function()
  vim.cmd([[%s/\r//ge]])
  vim.cmd("write")
end, { desc = "Clean ^M and save file" })
