-- e.g. in ~/.config/nvim/lua/plugins/snacks_custom.lua
return {
  {
    "folke/snacks.nvim",
    opts = {
      -- You can also tweak defaults here if you want.
    },
    keys = {
      {
        "<leader>fh",
        function()
          Snacks.picker.files({ hidden = true, no_ignore = true })
        end,
        desc = "Find Hidden Files",
      },
    },
  },
}
