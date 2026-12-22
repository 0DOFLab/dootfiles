-- =============================================================================
-- ┏━┓╻ ╻┏━╸╻  ╻
-- ┗━┓┣━┫┣╸ ┃  ┃
-- ┗━┛╹ ╹┗━╸┗━╸┗━╸
-- =============================================================================

-- Indentation
vim.opt_local.wrap = false
vim.opt_local.autoindent = true
vim.opt_local.smartindent = true
vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 3
vim.opt_local.shiftwidth = 3

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99

vim.opt_local.iskeyword:append("/,-")

-- Make the script executable on save
local sh_augroup = vim.api.nvim_create_augroup("ShellGroup", { clear = true })
vim.api.nvim_create_autocmd("FileWritePost", {
   group = sh_augroup,
   pattern = { "*.sh", "*.bash" },
   callback = function()
      vim.fn.system({ "chmod", "+x", vim.fn.expand("%:p") })
   end,
})
