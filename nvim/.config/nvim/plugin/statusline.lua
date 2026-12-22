-- =============================================================================
-- ┏━┓╺┳╸┏━┓╺┳╸╻ ╻┏━┓╻  ╻┏┓╻┏━╸
-- ┗━┓ ┃ ┣━┫ ┃ ┃ ┃┗━┓┃  ┃┃┗┫┣╸
-- ┗━┛ ╹ ╹ ╹ ╹ ┗━┛┗━┛┗━╸╹╹ ╹┗━╸
-- =============================================================================

-- =============================================================================
-- FUNCTIONS
-- =============================================================================

--------------------------------------------------------------------------------
---
function StatuslineGit()
   local git_branch = ''
   if vim.fn.exists('b:git_branch') ~= "" then
      local status = vim.fn.system('git rev-parse --abbrev-ref HEAD 2>/dev/null')
      if vim.v.shell_error == 0 then
         git_branch = vim.fn.substitute(status, '\n', '', 'g')
      end
   end
   return (git_branch ~= '' and '[' .. git_branch .. ']' or '¬' )
end

--------------------------------------------------------------------------------
--- Checks if past is set
function HasPaste()
   if vim.opt.paste:get() then
      return '  (PASTE)'
   else
      return ''
   end
end

--------------------------------------------------------------------------------
--- Read-only indicator
function StatuslineReadOnly()
   return vim.bo.readonly and ' [RO]' or ''
end

--------------------------------------------------------------------------------
--- Active LSP server name
function StatuslineLsp()
   local clients = vim.lsp.get_clients({ bufnr = 0 })
   if #clients == 0 then return '' end
   return ' | [' .. clients[1].name .. ']'
end

--------------------------------------------------------------------------------
-- Construct the status line
function BuildStatusline()
   return table.concat{
      "%#ErrorMsg#",
      "%{luaeval('HasPaste()')}",
      "%#Directory#",
      "%{luaeval('StatuslineGit()')}",
      "%{luaeval('StatuslineReadOnly()')}",
      "%#StatusLine#",
      " %f %m",
      "%#Comment#",
      "%=",
      "%#StatusLineNC#",
      " %y",
      "%{luaeval('StatuslineLsp()')}",
      " %{&fileencoding?&fileencoding:&encoding}",
      " %l:%c",
      " (%p%%)",
   }
end

-- =============================================================================
-- CONFIGURATION
-- =============================================================================
vim.opt.laststatus = 2
vim.o.statusline = BuildStatusline()
