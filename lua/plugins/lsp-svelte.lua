return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        svelte = {},
      },
      setup = {
        svelte = function(_, opts)
          require("lspconfig").svelte.setup(opts)
          return true
        end,
      },
    },
  },
}
