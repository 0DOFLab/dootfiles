require("util.buf_types")
require("util.functions")

-- =============================================================================
-- Commands
-- =============================================================================

-- Trim White space
vim.api.nvim_create_user_command('W', whitespace_trim, { desc = "Trim whitespace and save" })

-- Edit Neovim Configuration
vim.api.nvim_create_user_command('Vimrc', "edit $MYVIMRC", { desc = "Open VIMRC file" })

-- =============================================================================
-- Auto Commands
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Auto save when leaving a buffer
-- -----------------------------------------------------------------------------
vim.api.nvim_create_autocmd("BufLeave", {
   callback = function()
      if vim.bo.buftype == "" and vim.fn.bufname() ~= "" then
         vim.cmd("silent! wall")
      end
   end,
})

-- -----------------------------------------------------------------------------
-- Cursor Line
-- -----------------------------------------------------------------------------
local cursor_line_augroup = vim.api.nvim_create_augroup("CursorLine", { clear = true })
vim.api.nvim_create_autocmd("InsertEnter", {
   group = cursor_line_augroup,
   callback = function() vim.opt_local.cursorline = false end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
   group = cursor_line_augroup,
   callback = function() vim.opt_local.cursorline = true end,
})

-- -----------------------------------------------------------------------------
-- Disable Word Wrap
-- -----------------------------------------------------------------------------
vim.api.nvim_create_autocmd({"BufEnter", "FocusGained", "InsertLeave"}, {
   pattern = ProgBuf,
   callback = function()
      vim.opt_local.wrap = false
   end
})

-- -----------------------------------------------------------------------------
-- Line Numbers
-- -----------------------------------------------------------------------------
local line_numbers_augroup = vim.api.nvim_create_augroup("LineNumbers", { clear = true })

vim.api.nvim_create_autocmd("BufEnter", {
   group = line_numbers_augroup,
   callback = function()
      if lhas(ProgFileType, vim.bo.filetype) then
         vim.opt_local.number = true
         vim.opt_local.relativenumber = true
      end
   end,
})

vim.api.nvim_create_autocmd("InsertEnter", {
   group = line_numbers_augroup,
   callback = function()
      if lhas(ProgFileType, vim.bo.filetype) then
         vim.opt_local.number = true
         vim.opt_local.relativenumber = false
      end
   end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
   group = line_numbers_augroup,
   callback = function()
      if lhas(ProgFileType, vim.bo.filetype) then
         vim.opt_local.number = true
         vim.opt_local.relativenumber = true
      end
   end,
})

-- -----------------------------------------------------------------------------
-- Disable for terminal mode
-- -----------------------------------------------------------------------------
local term_augroup = vim.api.nvim_create_augroup("TermGroup", {clear = true})
vim.api.nvim_create_autocmd ("TermOpen", {
   group = term_augroup,
   pattern = {"*"},
   callback = function()
      vim.opt_local.number = false
      vim.opt_local.relativenumber = false
      vim.opt_local.spell = false
   end
})
-- vim.api.nvim_create_autocmd ({"BufEnter", "BufLeave", "FocusGained", "FocusLost"}, {
--    group = term_augroup,
--    pattern = {"term://*,*.pdf"},
--    callback = function()
--       vim.opt_local.number = false
--       vim.opt_local.relativenumber = false
--       vim.opt_local.spell = false
--    end
-- })
