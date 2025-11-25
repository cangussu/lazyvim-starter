return {
  "nvim-lualine/lualine.nvim",
  opts = {
    options = {
      -- Disable component separators. When the path is long, this may help.
      -- component_separators = "",
      -- section_separators = "",
    },
    sections = {
      lualine_c = {
        {
          "filename",
          -- Customize the path appearance
          -- 0: Just the filename
          -- 1: Relative path to the current working directory
          -- 2: Absolute path
          -- 3: Relative path with shortened directory names
          -- 4: Unique path relative to the current working directory
          path = 1,
        },
      },
    },
  },
}
