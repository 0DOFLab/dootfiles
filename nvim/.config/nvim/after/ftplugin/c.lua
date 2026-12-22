-- =============================================================================
-- ┏━╸ ╻┏━╸ ╻  ╻
-- ┃  ┏┛┃  ╺╋╸╺╋╸
-- ┗━╸╹ ┗━╸ ╹  ╹
-- =============================================================================

-- =============================================================================
-- Functions
-- =============================================================================

function CFormatBuffer()
   local format_file = vim.fn.findfile('.clang-format', vim.fn.expand('%:p:h') .. ';')
   if format_file and #format_file > 0 then
      local cursor_pos = vim.fn.getpos('.')
      vim.fn.system("clang-format --style=file -i " .. vim.fn.expand("%"))
      vim.fn.setpos('.', cursor_pos)
      vim.cmd('edit')
   end
end

-- ==============================================================================
-- Configuration
-- ==============================================================================

vim.opt_local.wrap = false
vim.opt_local.textwidth = 80

vim.opt_local.smartindent = false
vim.opt_local.autoindent = true
vim.opt_local.cindent = true
vim.opt_local.cinoptions = "b1(0,W4,m1"
vim.opt_local.cinkeys:append("0=break");

vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 3
vim.opt_local.shiftwidth = 3

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99

-- ==============================================================================
-- Auto-commands
-- ==============================================================================

local cc_augroup = vim.api.nvim_create_augroup("CCGroup", { clear = true })

vim.api.nvim_create_autocmd("BufWritePost", {
   group = cc_augroup,
   pattern = { "*.cpp", "*.c", "*.hpp", "*.h" },
   callback = CFormatBuffer,
})

vim.api.nvim_create_autocmd("QuickFixCmdPost", {
   group = cc_augroup,
   callback = function()
      if vim.fn.executable("fix-lsp") == 1 then
         vim.fn.system({ "fix-lsp" })
      end
   end,
})
