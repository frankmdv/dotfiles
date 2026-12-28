return {
  -- Explorador como buffer editable
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "echasnovski/mini.icons" },
    keys = { { "-", "<cmd>Oil<CR>", desc = "Explorador (directorio padre)" } },
    opts = {
      default_file_explorer = true,
      view_options = { show_hidden = true },
      keymaps = {
        ["q"] = "actions.close",
        -- Libres para moverse entre ventanas
        ["<C-h>"] = false,
        ["<C-l>"] = false,
      },
    },
  },

  -- Buscador
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader><space>", "<cmd>Telescope find_files hidden=true<CR>", desc = "Archivos" },
      { "<leader>ff", "<cmd>Telescope find_files hidden=true<CR>", desc = "Archivos" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Buscar texto" },
      { "<leader>fw", "<cmd>Telescope grep_string<CR>", desc = "Palabra bajo el cursor" },
      { "<leader>fb", "<cmd>Telescope buffers sort_mru=true<CR>", desc = "Buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recientes" },
      { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Ayuda" },
      { "<leader>fk", "<cmd>Telescope keymaps<CR>", desc = "Atajos" },
      { "<leader>fd", "<cmd>Telescope diagnostics<CR>", desc = "Diagnósticos" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Símbolos" },
      { "<leader>fc", "<cmd>Telescope colorscheme<CR>", desc = "Temas" },
      { "<leader>fR", "<cmd>Telescope resume<CR>", desc = "Retomar búsqueda" },
      { "<leader>/", "<cmd>Telescope current_buffer_fuzzy_find<CR>", desc = "Buscar en buffer" },
      {
        "<leader>fn",
        function()
          require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
        end,
        desc = "Config de nvim",
      },
    },
    config = function()
      local actions = require("telescope.actions")
      require("telescope").setup({
        defaults = {
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top" },
          file_ignore_patterns = { "^.git/", "node_modules/", "bin/", "obj/", "__pycache__/" },
          mappings = {
            i = { ["<C-j>"] = actions.move_selection_next, ["<C-k>"] = actions.move_selection_previous },
          },
        },
      })
      pcall(require("telescope").load_extension, "fzf")
    end,
  },

  -- Pares, surround y objetos de texto
  { "echasnovski/mini.pairs", event = "InsertEnter", opts = {} },
  { "echasnovski/mini.surround", event = "VeryLazy", opts = {} },
  { "echasnovski/mini.ai", event = "VeryLazy", opts = {} },

  -- Cierra/renombra tags HTML y JSX
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
}
