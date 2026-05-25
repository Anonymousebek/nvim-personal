return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        denols = {
          root_dir = function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            local deno_root = vim.fs.find({ "deno.json", "deno.jsonc" }, {
              path = fname,
              upward = true,
              type = "file",
            })[1]
            if deno_root then
              on_dir(vim.fn.fnamemodify(deno_root, ":h"))
            end
          end,
          init_options = {
            enable = true,
            unstable = true,
          },
        },
        vtsls = {
          root_dir = function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            -- Don't attach vtsls if inside a deno project
            local deno_root = vim.fs.find({ "deno.json", "deno.jsonc" }, {
              path = fname,
              upward = true,
              type = "file",
            })[1]
            if deno_root then
              return
            end
            local pkg_root = vim.fs.find({ "package.json", "tsconfig.json" }, {
              path = fname,
              upward = true,
              type = "file",
            })[1]
            if pkg_root then
              on_dir(vim.fn.fnamemodify(pkg_root, ":h"))
            end
          end,
          single_file_support = false,
        },
      },
    },
  },
}
