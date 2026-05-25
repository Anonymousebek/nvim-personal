return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    indent = {
      enable = true,
      disable = { "python", "htmldjango" },
    },
    ensure_installed = {
      "htmldjango",
    },
    highlight = {
      disable = { "htmldjango" },
    },
  },
}
