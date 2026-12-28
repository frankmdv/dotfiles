return {
  -- Renderizado dentro del editor
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.icons" },
    keys = { { "<leader>mr", "<cmd>RenderMarkdown toggle<CR>", desc = "Alternar render" } },
    opts = {},
  },

  -- Preview en el navegador
  {
    "iamcco/markdown-preview.nvim",
    ft = "markdown",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && npm install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    keys = { { "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", desc = "Preview en navegador" } },
  },
}
