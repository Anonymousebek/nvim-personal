return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        html = {
          filetypes = { "html", "templ", "htmldjango" },
        },

        pylsp = { enabled = false },
      },
    },
  },
}
