return {
  {
    "gbprod/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nord").setup({
        transparent = true,
      })
      vim.cmd.colorscheme("nord")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = function()
      local opts = {
        options = {
          component_separators = { left = "|", right = "|" },
          section_separators = { left = "", right = "" },
        },
        sections = {
          lualine_a = {
            {
              "mode",
              fmt = function(mode)
                local sub = string.sub
                return sub(mode, 2, 2) == "-" and sub(mode, 3, 3) or sub(mode, 1, 1)
              end,
            },
          },
          lualine_b = { "branch" },
          lualine_x = {
            {
              "filetype",
              padding = { right = 1 },
            },
            "encoding",
          },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
        extensions = { "neo-tree", "mason", "lazy" },
      }
      return opts
    end,
  },
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            highlight = "Directory",
            text_align = "center",
          },
        },
        always_show_bufferline = false,
      },
    },
  },
}
