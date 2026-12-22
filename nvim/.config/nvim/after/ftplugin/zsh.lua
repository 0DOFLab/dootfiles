-- =============================================================================
-- ╺━┓┏━┓╻ ╻
-- ┏━┛┗━┓┣━┫
-- ┗━╸┗━┛╹ ╹
-- =============================================================================

-- Load in the shell defaults
vim.cmd.runtime({"after/ftplugin/sh.lua",  bang = true })

-- Make the script executable
local zsh_augroup = vim.api.nvim_create_augroup("ZshGroup", { clear = true })
vim.api.nvim_create_autocmd("FileWritePost", {
   group = zsh_augroup,
   pattern = { "*.zsh" },
   callback = function()
      vim.fn.system({ "chmod", "+x", vim.fn.expand("%:p") })
   end,
})
