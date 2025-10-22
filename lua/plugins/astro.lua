-- ~/.config/nvim/lua/plugins/astro.lua

return {
  -- 1. nvim-lspconfig and filetype setting
  {
    "neovim/nvim-lspconfig",
    -- The 'init' function runs before the plugin loads and is the right place
    -- for global settings like autocommands.
    init = function()
      -- Define the autocommand to ensure .astro files get the 'astro' filetype
      vim.api.nvim_create_autocmd("BufReadPost", {
        pattern = "*.astro",
        callback = function()
          vim.bo.filetype = "astro"
        end,
      })
    end,
    -- Add the astro LSP server to the default list of servers
    opts = {
      servers = {
        astro = {}, -- Adds the 'astro' language server (from mason)
      },
    },
  },

  -- 2. Configure conform.nvim (Formatter)
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.astro = { "prettierd" }
    end,
  },

  -- 3. Treesitter (Syntax Highlighting/Parsing)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "astro" })
    end,
  },
}
