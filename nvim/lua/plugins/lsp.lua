-- just LSP (go-to-definition, hover, references); no formatters/debuggers
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {},
        gopls = {},
        rust_analyzer = {},
      },
    },
  },
}
