-- =============================================================================
-- ┏┳┓┏━┓┏━┓╻┏ ╺┳┓┏━┓╻ ╻┏┓╻
-- ┃┃┃┣━┫┣┳┛┣┻┓ ┃┃┃ ┃┃╻┃┃┗┫
-- ╹ ╹╹ ╹╹┗╸╹ ╹╺┻┛┗━┛┗┻┛╹ ╹
-- =============================================================================

--==============================================================================
-- FUNCTIONS
--==============================================================================

--------------------------------------------------------------------------------
---
local function should_reflow()
  local line = vim.api.nvim_get_current_line()
  -- tables
  if line:match("^%s*|") then
    return false
  end
  -- headings
  if line:match("^%s*#") then
    return false
  end
  -- fenced code: the fence line itself, or anything inside
  if line:match("^%s*```") then
    return false
  end
  local lnum = vim.api.nvim_win_get_cursor(0)[1]
  for i = lnum - 1, 1, -1 do
    local l = vim.api.nvim_buf_get_lines(0, i - 1, i, false)[1] or ""
    if l:match("^%s*```") then
      return false
    end
    if l == "" then
      break
    end
  end
  return true
end

--------------------------------------------------------------------------------
---
local function toggle()
  local fo = vim.bo.formatoptions
  if should_reflow() then
    if not fo:find("[at]") then
      fo = fo .. "at"
    end
  else
    fo = fo:gsub("[at]", "")
  end
  vim.bo.formatoptions = fo
end

--==============================================================================
-- COMMANDS
--==============================================================================

-- Context aware, automatic text reflow. In "normal" paragraphs, the text is
-- automatically reflowed, but in tables, headings, and fenced code regions, the
-- text is not reflowed.
--
-- This automation is done by adding and removing `a` from the format options in
-- `toggle()`. Each time you update the buffer, the check is made as to whether
-- the `a` flag should be added or removed from the format options.
vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
  buffer = 0,
  callback = toggle,
})

--==============================================================================
-- CONFIGURATION
--==============================================================================

vim.opt_local.formatoptions:append("a")
vim.opt_local.wrap = true
vim.opt_local.textwidth = 80
vim.opt_local.spell = true
vim.opt_local.number = false
vim.opt_local.relativenumber = false
vim.opt_local.colorcolumn = ""
