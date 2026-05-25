local is_term_fullscreen = false
local height = 0.4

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
      {
        "<c-f>",
        function()
          local term = Snacks.terminal.get(nil, { id = "main" })

          if term and is_term_fullscreen then
            vim.cmd("resize " .. math.floor(vim.o.lines) * height)
            is_term_fullscreen = false
          end

          if term and not is_term_fullscreen then
            vim.cmd("resize " .. vim.o.lines)
            is_term_fullscreen = true
          end
        end,
        mode = { "n", "t" },
      },
      { "<esc><esc>", "<c-\\><c-n>", mode = "t" },
      { "<esc>", "<c-\\><c-n>", mode = "t", nowait = true },
    },
    opts = {
      terminal = {
        stack = false,
        win = { position = "bottom", height = height },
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
