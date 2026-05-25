return {
  "andythigpen/nvim-coverage",
  version = "*",
  config = function()
    require("coverage").setup({
      auto_reload = true,
    })
  end,
  -- "andythigpen/nvim-coverage",
  -- opts = {
  --   auto_reload = true,
  --   commands = true,
  --   highlights = {
  --     covered = { fg = "#C3E88D" },
  --     uncovered = { fg = "#F07178" },
  --   },
  --   lang = {
  --     python = {
  --       coverage_file = ".coverage",
  --       coverage_command = "coverage json -q -o -",
  --     },
  --   },
  -- },
}
