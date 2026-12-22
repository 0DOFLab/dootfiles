-- =============================================================================
-- ┏━┓╻ ╻╺┳╸╻ ╻┏━┓┏┓╻
-- ┣━┛┗┳┛ ┃ ┣━┫┃ ┃┃┗┫
-- ╹   ╹  ╹ ╹ ╹┗━┛╹ ╹
-- =============================================================================

-- =============================================================================
-- Functions
-- =============================================================================

--------------------------------------------------------------------------------
--- Automatically format python buffer if [tool.black] is configured in pyproject.toml
local function python_format_buffer()
   local pyproject = vim.fn.findfile("pyproject.toml", vim.fn.expand("%:p:h") .. ";")
   if pyproject == "" then return end

   local lines = vim.fn.readfile(pyproject)
   for _, line in ipairs(lines) do
      if line:match("%[tool%.black%]") then
         local file = vim.fn.expand("%:p")
         local cursor_pos = vim.api.nvim_win_get_cursor(0)
         vim.system({ "black", "-q", file }, { text = true }, function(result)
            if result.code == 0 then
               vim.schedule(function()
                  vim.cmd("checktime")
                  vim.api.nvim_win_set_cursor(0, cursor_pos)
               end)
            end
         end)
         return
      end
   end
end

--------------------------------------------------------------------------------
--- Manually format Python buffer
local function format_with_black()
   local file = vim.api.nvim_buf_get_name(0)
   if file == "" then
      vim.notify("[Black] No file to format", vim.log.levels.WARN)
      return
   end
   if vim.bo.modified then
      vim.cmd("write")
   end
   vim.system({ "black", file }, { text = true }, function(result)
      vim.schedule(function()
         if result.code == 0 then
            vim.cmd("checktime")
            vim.notify("[Black] Formatting complete")
         else
            vim.notify("[Black] " .. (result.stderr or "Failed"), vim.log.levels.ERROR)
         end
      end)
   end)
end

-- =============================================================================
-- Configuration
-- =============================================================================

vim.opt_local.wrap = false
vim.opt_local.colorcolumn = { 79, 99 }

vim.opt_local.autoindent = true
vim.opt_local.smartindent = true
vim.opt_local.expandtab = true
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4

vim.opt_local.foldmethod = "expr"
vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldlevel = 99

vim.opt_local.iskeyword:append(":")

-- =============================================================================
-- Commands
-- =============================================================================

vim.api.nvim_create_user_command("Black", format_with_black, { desc = "Format with Black" })
vim.keymap.set("n", "<leader>Fb", format_with_black, { desc = "Format with Black" })

-- =============================================================================
-- Auto-commands
-- =============================================================================

local python_augroup = vim.api.nvim_create_augroup("PythonGroup", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", {
   group = python_augroup,
   pattern = { "*.py" },
   callback = python_format_buffer,
})   
