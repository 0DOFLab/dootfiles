-- =============================================================================
-- ╺┳╸┏━╸╻  ┏━╸┏━┓┏━╸┏━┓┏━┓┏━╸
--  ┃ ┣╸ ┃  ┣╸ ┗━┓┃  ┃ ┃┣━┛┣╸
--  ╹ ┗━╸┗━╸┗━╸┗━┛┗━╸┗━┛╹  ┗━╸
-- =============================================================================

-- =============================================================================
-- FUNCTIONS
-- =============================================================================

local function keymap(mode, lhs, rhs, opts)
   vim.keymap.set(mode, lhs, rhs, opts or {})
end

local function symbol_picker(lhs, symbols, desc)
   keymap('n', lhs, function()
      require('telescope.builtin').lsp_document_symbols({ symbols = symbols })
   end, { desc = desc })
end

-- =============================================================================
-- CONFIGURATION
-- =============================================================================

return {
   'nvim-telescope/telescope.nvim',
   -- tag = '0.1.8',
   dependencies = { { 'nvim-lua/plenary.nvim' } },
   config = function()
      local tel = require('telescope.builtin')
      local ta = require('telescope.actions')
      local qflist = ta.smart_send_to_qflist + ta.open_qflist

      -- Search
      keymap('n', '<leader>fb', tel.buffers, { desc = 'Buffers' })
      keymap('n', '<leader>ff', tel.find_files, { desc = 'Find files' })
      keymap('n', '<leader>fg', tel.live_grep, { desc = 'Live grep' })
      keymap('n', '<leader>fh', tel.help_tags, { desc = 'Help tags' })
      keymap('n', '<leader>fk', tel.keymaps, { desc = 'Search keymap' })
      keymap('n', '<leader>fo', tel.oldfiles, { desc = 'Find old files' })
      keymap('n', '<leader>fr', tel.resume, { desc = 'Resume previous picker' })

      -- Git
      keymap('n', '<leader>gf', tel.git_files, { desc = 'Git files' })
      keymap('n', '<leader>gc', tel.git_branches, { desc = 'Git branches' })

      -- LISP symbols
      local tel = require('telescope.builtin')

      symbol_picker('<leader>la', { 'method', 'function', 'field', 'variable', 'constant' }, 'List everything')
      symbol_picker('<leader>lm', { 'method', 'function' }, 'List methods')
      symbol_picker('<leader>lv', { 'field', 'variable', 'constant' }, 'List variables')
      keymap('n', '<leader>fi', tel.lsp_document_symbols, { desc = "Document symbols" })
      keymap('n', '<leader>fI', tel.lsp_workspace_symbols, { desc = "Workspace symbols" })

      require('telescope').setup({
         pickers = {
            colorscheme = { enable_preview = true },
         },
         defaults = {
            mappings = {
               i = { ['<M-q>'] = qflist },
               n = { ['<M-q>'] = qflist },
            },
         },
      })
   end,
}
