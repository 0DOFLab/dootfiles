-- =============================================================================
-- ┏━┓╻╺┳┓┏━╸┏┓ ┏━┓┏━┓
-- ┗━┓┃ ┃┃┣╸ ┣┻┓┣━┫┣┳┛
-- ┗━┛╹╺┻┛┗━╸┗━┛╹ ╹╹┗╸
-- =============================================================================

-- =============================================================================
-- VARIABLES
-- =============================================================================
vim.g.netrw_liststyle = 3 -- Use tree view
vim.g.netrw_banner = 0 -- Hide banner
vim.g.netrw_altv = 1          -- default to vsplit when opening files
vim.g.netrw_browse_split = 4  -- open in a new window (4 = vsplit)

-- =============================================================================
-- FUNCTIONS
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Open the sidebar
function ToggleSidebar()
 vim.cmd("20Lex")
end

-- =============================================================================
-- DEFAULT KEY BINDINGS
-- =============================================================================
-- Map keys to open and close the sidebar
vim.keymap.set('n', '<leader>sb', ToggleSidebar, {noremap = true, silent = true})

vim.api.nvim_create_autocmd("FileType", {
   pattern = "netrw",
   callback = function(args)
      vim.keymap.set('n', '<Esc>', '<cmd>close<CR>', { buffer = true, desc = "Close" })
      vim.keymap.set('n', 'v', '<Nop>', { buffer = true, desc = "Unbound" })
      vim.keymap.set('n', 'o', function()
         local file = vim.fn.expand('<cfile>')
         if file ~= '' then
            vim.cmd('vsplit ' .. vim.fn.fnameescape(file))
         end
      end, { buffer = args.buf, desc = "Vsplit" })
   end,
})
