-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
return {
  { "<leader>fh", LazyVim.pick("files", { hidden = true }), desc = "Find Files (Root Dir hidden)" },
}
