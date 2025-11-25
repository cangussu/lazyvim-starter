return {
  -- {
  --   "akinsho/bufferline.nvim",
  --   init = function()
  --     -- Fix for catppuccin theme integration
  --     local bufline = require("catppuccin.groups.integrations.bufferline")
  --     function bufline.get()
  --       return bufline.get_theme()
  --     end
  --   end,
  -- },
  {
    "nvim-lspconfig",
    opts = {
      -- ... other LSP configurations
      on_attach = function(client, bufnr)
        -- ... other on_attach logic
        local bufopts = { noremap = true, silent = true, buffer = bufnr }

        -- Map 'gk' to open references in a vertical split
        vim.keymap.set("n", "gk", function()
          vim.cmd("vsplit") -- Create a vertical split
          vim.lsp.buf.references() -- Open references in the new split
        end, bufopts)
      end,
    },
  },
  {
    -- https://github.com/Saghen/blink.cmp/discussions/1173#discussioncomment-12238384
    "saghen/blink.cmp",
    opts = function(_, opts)
      local completion_toggle = Snacks.toggle({
        name = "Completion",
        get = function()
          return vim.b.completion
        end,
        set = function(state)
          vim.b.completion = state
        end,
      })

      local function toggle_completion()
        require("blink.cmp").hide()
        completion_toggle:toggle()
      end

      vim.keymap.set({ "i", "n" }, "<C-q>", toggle_completion, { desc = "Toggle Completion" })
      opts.enabled = function()
        return vim.b.completion
      end

      return opts
    end,
  },
}
