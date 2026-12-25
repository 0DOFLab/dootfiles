-- =============================================================================
-- ┏┓╻┏━╸╺┳╸┏━┓╻ ╻
-- ┃┗┫┣╸  ┃ ┣┳┛┃╻┃
-- ╹ ╹┗━╸ ╹ ╹┗╸┗┻┛
-- =============================================================================

--"=============================================================================
-- Configuration
--"=============================================================================

vim.opt_local.number = false
vim.opt_local.relativenumber = false
vim.opt_local.colorcolumn = ""
vim.opt_local.signcolumn = "no"
vim.opt_local.spell = false
vim.opt_local.cursorline = true

--"=============================================================================
-- Appearance
--"=============================================================================

vim.api.nvim_set_hl(0, "netrwMarkFile", { link = "Search" })

--"=============================================================================
-- Keybindings
--"=============================================================================

local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

map("<C-r>", "<C-l>", "Refresh directory listing")
map("<C-l>", "<C-w>l", "Focus file window")
map("<Esc>", "<Cmd>close<CR>", "Close sidebar")
map("-", "-", "Mark / unmark file")
