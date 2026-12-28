return {
  {
    "gbprod/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nord").setup({ transparent = true })
      vim.cmd.colorscheme("nord")
    end,
  },

  { "echasnovski/mini.icons", lazy = true, opts = {}, init = function()
    package.preload["nvim-web-devicons"] = function()
      require("mini.icons").mock_nvim_web_devicons()
      return package.loaded["nvim-web-devicons"]
    end
  end },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        theme = "nord",
        globalstatus = true,
        component_separators = { left = "|", right = "|" },
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(mode)
              return mode:sub(2, 2) == "-" and mode:sub(3, 3) or mode:sub(1, 1)
            end,
          },
        },
        lualine_b = { "branch", "diff" },
        lualine_c = { { "filename", path = 1 }, "diagnostics" },
        lualine_x = { "filetype", "encoding" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      extensions = { "oil", "mason", "lazy", "quickfix", "nvim-dap-ui" },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "código" },
        { "<leader>d", group = "debug" },
        { "<leader>f", group = "buscar" },
        { "<leader>g", group = "git" },
        { "<leader>m", group = "markdown" },
        { "<leader>q", group = "salir" },
      },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Atajos del buffer",
      },
    },
  },
}
