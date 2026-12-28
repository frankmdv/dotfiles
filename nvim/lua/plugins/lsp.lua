-- Nombres de paquetes de Mason (servidores, formateadores y adaptadores de debug)
local tools = {
  -- LSP
  "lua-language-server", "vtsls", "html-lsp", "css-lsp", "tailwindcss-language-server",
  "emmet-language-server", "eslint-lsp", "json-lsp", "basedpyright", "ruff", "roslyn",
  -- Formato
  "stylua", "prettierd", "csharpier",
  -- Debug
  "netcoredbg", "debugpy", "js-debug-adapter",
}

return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    keys = { { "<leader>cm", "<cmd>Mason<CR>", desc = "Mason" } },
    opts = {
      registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry", -- roslyn (C#)
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "WhoIsSethDaniel/mason-tool-installer.nvim",
      "saghen/blink.cmp",
    },
    config = function()
      -- Capacidades de completado para todos los servidores
      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            workspace = { checkThirdParty = false },
            completion = { callSnippet = "Replace" },
            hint = { enable = true },
          },
        },
      })

      vim.lsp.config("vtsls", {
        settings = {
          typescript = { inlayHints = { parameterNames = { enabled = "literals" } } },
          javascript = { inlayHints = { parameterNames = { enabled = "literals" } } },
        },
      })

      vim.lsp.config("basedpyright", {
        settings = {
          basedpyright = {
            analysis = { typeCheckingMode = "standard" },
            disableOrganizeImports = true, -- lo hace ruff
          },
        },
      })

      vim.lsp.config("emmet_language_server", {
        filetypes = { "html", "css", "javascriptreact", "typescriptreact" },
      })

      -- mason-lspconfig habilita automáticamente los servidores instalados
      require("mason-lspconfig").setup({
        automatic_enable = { exclude = { "stylua" } }, -- stylua va por conform
      })
      -- Se carga después de VimEnter, así que se dispara a mano
      require("mason-tool-installer").setup({ ensure_installed = tools, run_on_start = false })
      require("mason-tool-installer").check_install(false)

      -- Atajos al adjuntar un servidor
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
        callback = function(ev)
          local function map(keys, fn, desc, mode)
            vim.keymap.set(mode or "n", keys, fn, { buffer = ev.buf, desc = desc })
          end
          local tb = function(name)
            return function()
              require("telescope.builtin")[name]()
            end
          end

          map("gd", tb("lsp_definitions"), "Ir a definición")
          map("grr", tb("lsp_references"), "Referencias")
          map("gI", tb("lsp_implementations"), "Implementaciones")
          map("gy", tb("lsp_type_definitions"), "Definición de tipo")
          map("gD", vim.lsp.buf.declaration, "Declaración")
          map("<leader>cr", vim.lsp.buf.rename, "Renombrar")
          map("<leader>ca", vim.lsp.buf.code_action, "Acción de código", { "n", "x" })
          map("<leader>cs", tb("lsp_document_symbols"), "Símbolos del documento")
          map("<C-k>", vim.lsp.buf.signature_help, "Firma", "i")

          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client and client:supports_method("textDocument/inlayHint") then
            map("<leader>ch", function()
              vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
            end, "Alternar inlay hints")
          end
        end,
      })
    end,
  },

  -- API de Neovim para editar tu propia config en Lua
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } } },
  },

  -- C# con Roslyn
  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    opts = {},
  },
}
