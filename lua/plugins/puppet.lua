---@type vim.lsp.Config
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        puppet = {
          cmd = { "puppet-languageserver", "--stdio" },
          filetypes = { "puppet" },
          root_markers = {
            "manifests",
            ".puppet-lint.rc",
            "hiera.yaml",
            ".git",
          },
        },
      },
    },
  },
  { "rodjek/vim-puppet" },
}

