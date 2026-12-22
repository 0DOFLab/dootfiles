-- =============================================================================
-- ┏━┓╻  ┏━┓┏┓╻╺┳╸┏┳┓╻ ╻┏┳┓╻
-- ┣━┛┃  ┣━┫┃┗┫ ┃ ┃┃┃┃ ┃┃┃┃┃
-- ╹  ┗━╸╹ ╹╹ ╹ ╹ ╹ ╹┗━┛╹ ╹┗━╸
-- =============================================================================

-- Indentation
vim.opt_local.wrap = false
vim.opt_local.autoindent = true
vim.opt_local.smartindent = true
vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 3
vim.opt_local.shiftwidth = 3

-- Keymaps
vim.keymap.set("n", "<leader><leader>", function()
   local current_file = vim.api.nvim_buf_get_name(0)
   local base = current_file:match("(.+)%..+")
   if not base then return end

   local pdf_file = base .. ".pdf"
   local png_file = base .. ".png"

   if vim.uv.fs_stat(pdf_file) then
      vim.cmd("silent !nohup zathura " .. vim.fn.shellescape(pdf_file) .. " >/dev/null 2>&1 &")
   elseif vim.uv.fs_stat(png_file) then
      vim.cmd("silent !nohup feh " .. vim.fn.shellescape(png_file) .. " >/dev/null 2>&1 &")
   else
      vim.notify("No corresponding .pdf or .png file found", vim.log.levels.WARN)
   end
end, { silent = true, buffer = true, noremap = true, desc = "Open diagram preview" })   
