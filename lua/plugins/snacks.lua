return {
  {
    "folke/snacks.nvim",

    keys = {
      {
        "<c-/>",
        function()
          Snacks.terminal.toggle(nil, { id = "main" })
        end,
        mode = { "n", "t" },
        desc = "Toggle Terminal",
      },
    },
    opts = {
      terminal = {
        stack = false,
        win = { position = "bottom" },
      },
      dashboard = {
        preset = {
          header = [[
  Hello, Anonymousebek!
          ]],
        },
      },
    },
  },
}
