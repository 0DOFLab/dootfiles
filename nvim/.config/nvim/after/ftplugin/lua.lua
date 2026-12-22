-- =============================================================================
-- ╻  ╻ ╻┏━┓
-- ┃  ┃ ┃┣━┫
-- ┗━╸┗━┛╹ ╹
-- =============================================================================

--==============================================================================
-- Configuration
--==============================================================================

vim.opt_local.wrap = false
vim.opt_local.autoindent = true
vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 3
vim.opt_local.shiftwidth = 3
vim.opt_local.textwidth = 80

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99

-- =============================================================================
-- Auto-commands
-- =============================================================================

local lua_augroup = vim.api.nvim_create_augroup("LuaGroup", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", {
   group = lua_augroup,
   pattern = { "*.lua" },
   callback = function()
      if vim.fn.executable("stylua") == 1 then
         local file = vim.fn.expand("%:p")
         local cursor_pos = vim.api.nvim_win_get_cursor(0)
         vim.system({ "stylua", "--color", "Always", file }, { text = true }, function(result)
            if result.code == 0 then
               vim.schedule(function()
                  vim.cmd("checktime")
                  vim.api.nvim_win_set_cursor(0, cursor_pos)
               end)
            end
         end)
      end
   end,
})
