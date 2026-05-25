-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.relativenumber = true
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.expandtab = true

vim.filetype.add({
  extension = {
    html = "htmldjango",
  },
})

vim.keymap.set("n", "gi", vim.lsp.buf.implementation)

local term_bufnr = nil
local term_win_id = nil

local function toggle_terminal()
  if term_win_id and vim.api.nvim_win_is_valid(term_win_id) then
    vim.api.nvim_win_close(term_win_id, true)
    term_win_id = nil
    return
  end
  if not term_bufnr or not vim.api.nvim_buf_is_valid(term_bufnr) then
    term_bufnr = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_buf_set_name(term_bufnr, "SharedTerminal")
    vim.fn.termopen(vim.o.shell)
  end
  vim.cmd("split") -- or "vsplit" or "belowright split"
  term_win_id = vim.api.nvim_get_current_win()
  vim.api_win_set_buf = vim.api.nvim_win_set_buf
  vim.api.nvim_win_set_buf(term_win_id, term_bufnr)
  vim.cmd("startinsert")
end

vim.keymap.set("n", "<C-_>", toggle_terminal, { silent = true })
vim.keymap.set("t", "<C-_>", function()
  vim.cmd("stopinsert")
  toggle_terminal()
end, { silent = true })
