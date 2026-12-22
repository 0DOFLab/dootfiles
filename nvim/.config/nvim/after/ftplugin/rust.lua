-- =============================================================================
--┏━┓╻ ╻┏━┓╺┳╸
--┣┳┛┃ ┃┗━┓ ┃
--╹┗╸┗━┛┗━┛ ╹
-- =============================================================================

-- =============================================================================
-- Configuration
-- =============================================================================

vim.opt_local.wrap = false
vim.opt_local.textwidth = 0

vim.opt_local.autoindent = true
vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99

vim.opt_local.formatprg = "rustfmt --edition 2021"
vim.opt_local.makeprg = "cargo build 2>&1"

-- =============================================================================
-- Auto-commands
-- =============================================================================

local rust_augroup = vim.api.nvim_create_augroup("RustGroup", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
   group = rust_augroup,
   pattern = { "*.rs" },
   callback = function()
      if vim.fn.executable("rustfmt") == 1 then
         vim.cmd("silent normal! gg?gqg?")
      end
   end,
})
