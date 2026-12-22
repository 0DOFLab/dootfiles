-- =============================================================================
-- ╻  ┏━┓╺┳╸┏━╸╻ ╻
-- ┃  ┣━┫ ┃ ┣╸ ┏╋┛
-- ┗━╸╹ ╹ ╹ ┗━╸╹ ╹
-- =============================================================================

vim.opt_local.wrap = true
vim.opt_local.textwidth = 0

vim.opt_local.smartindent = false
vim.opt_local.autoindent = true

vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 3
vim.opt_local.shiftwidth = 3

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99
