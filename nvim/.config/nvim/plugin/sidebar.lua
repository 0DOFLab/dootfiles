-- =============================================================================
-- ┏━┓╻╺┳┓┏━╸┏┓ ┏━┓┏━┓
-- ┗━┓┃ ┃┃┣╸ ┣┻┓┣━┫┣┳┛
-- ┗━┛╹╺┻┛┗━╸┗━┛╹ ╹╹┗╸
-- =============================================================================

-- =============================================================================
-- VARIABLES
-- =============================================================================

vim.g.netrw_liststyle = 3 -- tree view
vim.g.netrw_banner = 0 -- hide banner
vim.g.netrw_altv = 1 -- open files in a vertical split
vim.g.netrw_browse_split = 4
vim.g.netrw_winsize = 20 -- geometry lives here, not in the command
vim.g.netrw_keepdir = 0
vim.g.netrw_sort_options = "i"
vim.g.netrw_list_hide = [[\v^\.\.$]]

-- =============================================================================
-- FUNCTIONS
-- =============================================================================

--------------------------------------------------------------------------------
--- Open the netrw sidebar
local function open_sidebar()
  vim.cmd("20Lex")
  vim.wo.winfixwidth = true -- keep width when other windows change
end

--------------------------------------------------------------------------------
--- Toggle the netrw sidebar
function ToggleSidebar()
  local netrw_win = vim.tbl_filter(function(w)
    local bt = vim.api.nvim_win_get_buf(w)
    return vim.bo[bt].filetype == "netrw"
  end, vim.api.nvim_tabpage_list_wins(0))

  if #netrw_win > 0 then
    vim.api.nvim_win_close(netrw_win[1], true)
  else
    open_sidebar()
  end
end

-- =============================================================================
-- DEFAULT KEY BINDINGS
-- =============================================================================

vim.keymap.set("n", "<leader>sb", ToggleSidebar, { noremap = true, silent = true, desc = "Toggle sidebar" })
