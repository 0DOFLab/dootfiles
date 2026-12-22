-- =============================================================================
-- ╻┏ ┏━╸╻ ╻┏┓ ╻┏┓╻╺┳┓╻┏┓╻┏━╸┏━┓
-- ┣┻┓┣╸ ┗┳┛┣┻┓┃┃┗┫ ┃┃┃┃┗┫┃╺┓┗━┓
-- ╹ ╹┗━╸ ╹ ┗━┛╹╹ ╹╺┻┛╹╹ ╹┗━┛┗━┛
-- =============================================================================

-- =============================================================================
-- Normal Keybindings
-- =============================================================================

-- Leader Key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- -----------------------------------------------------------------------------
-- Copy/Paste
-- -----------------------------------------------------------------------------

vim.keymap.set('n', 'YY', function() vim.cmd('%y +') end, { desc = "Copy entire buffer" })

-- -----------------------------------------------------------------------------
-- Auto Correct Spelling
-- -----------------------------------------------------------------------------

local spell_augroup = vim.api.nvim_create_augroup("SpellGroup", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
   group = spell_augroup,
   pattern = DocBuf,
   callback = function(args)
      vim.keymap.set('n', '<leader><leader>', "ms[s1z=`s",
         { buffer = args.buf, noremap = true, silent = true })
   end,
})
vim.api.nvim_create_autocmd("FileType", {
   group = spell_augroup,
   pattern = UmlBuf,
   callback = function(args)
      vim.keymap.set('n', '<leader><leader>', ":vsplit<CR>:e %:r.utxt<CR>",
         { buffer = args.buf, noremap = true, silent = true })
   end,
})

-- Shortcuts using <leader>
vim.keymap.set('n', "<leader>sn", "]s", { silent = true, desc = "Next spelling error" })
vim.keymap.set('n', "<leader>sp", "[s", { silent = true, desc = "Previous spelling error" })
vim.keymap.set('n', "<leader>sa", "zg", { silent = true, desc = "Add word to spell" })
vim.keymap.set('n', "<leader>s?", "z=", { silent = true, desc = "Fix spelling" })
vim.keymap.set('n', "<leader>s1", "1z=", { silent = true, desc = "Fix spelling (1)" })

-- -------------------------------------------------------------------------------
-- Search/Replace
-- -------------------------------------------------------------------------------

-- Center on search hits
vim.keymap.set('n', 'n', 'nzz')
vim.keymap.set('n', 'N', 'Nzz')

-- -----------------------------------------------------------------------------
-- Code Folding
-- -----------------------------------------------------------------------------

vim.keymap.set('n', "<leader>,fe", function() vim.opt.foldenable = true end, { silent = true, desc = "Fold enable" })
vim.keymap.set('n', "<leader>,fs", function() vim.opt.foldenable = false end, { silent = true, desc = "Fold disable" })

-- -----------------------------------------------------------------------------
-- Open current pdf in $PDF_READER
-- -----------------------------------------------------------------------------

local pdf_augroup = vim.api.nvim_create_augroup("PDFGroup", { clear = true })
vim.api.nvim_create_autocmd("BufReadPre", {
   group = pdf_augroup,
   pattern = { "*.pdf" },
   callback = function(args)
      vim.keymap.set('n', '<leader><leader>',
         function()
            vim.fn.system(vim.fn.getenv("PDF_READER") .. " '" .. vim.fn.expand("%:r") .. ".pdf'")
         end,
         { buffer = args.buf, silent = true, desc = "Open PDF in reader" })
   end,
})

-- -----------------------------------------------------------------------------
-- Macros
-- -----------------------------------------------------------------------------

vim.keymap.set('n', 'Q', '@@', { noremap = true, silent = true, desc = "Rerun last macro" })

-- -----------------------------------------------------------------------------
-- Terminal
-- -----------------------------------------------------------------------------

vim.keymap.set('n', "<leader>ot", function()
   vim.cmd("split | terminal")
   vim.cmd("wincmd J | resize 10")
end, { silent = true, desc = "Open terminal" })
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>', { silent = true, desc = "Exit terminal mode" })

-- -----------------------------------------------------------------------------
-- WORKSPACE MANAGEMENT
-- -----------------------------------------------------------------------------

-- Create window panes
vim.keymap.set("n", "<leader>sv", ":vsplit<Enter>", { desc = "Vsplit" })
vim.keymap.set("n", "<leader>sh", ":split<Enter>", { desc = "Split" })

-- Change size of window panes
vim.keymap.set("n", "<C-Up>", "<C-w>+", { desc = "Window taller" })
vim.keymap.set("n", "<C-Down>", "<C-w>-", { desc = "Window shorter" })
vim.keymap.set("n", "<C-Left>", "<C-w><", { desc = "Window narrower" })
vim.keymap.set("n", "<C-Right>", "<C-w>>", { desc = "Window wider" })

-- Changing window pane
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Window right" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Window down" })

-- Create/Close/Duplicate Tabs
vim.keymap.set("n", "<leader>tn", ":tabe<CR>", { desc = "New tab" })
vim.keymap.set("n", "<leader>tc", ":tabclose<CR>", { desc = "Close tab" })
vim.keymap.set("n", "<leader>to", ":tabonly<CR>", { desc = "Tab only" })
vim.keymap.set("n", "<leader>tm", ":tabmove<SPACE>", { desc = "Move tab" })
vim.keymap.set("n", "<leader>tl", ":tabnext<CR>", { desc = "Next tab" })
vim.keymap.set("n", "<leader>th", ":tabprevious<CR>", { desc = "Previous tab" })
vim.keymap.set("n", "<leader>td", ':let @t = expand("%")<CR>:tabe<CR>:e <C-r>t<CR>', { desc = "Duplicate tab" })

-- =============================================================================
-- Visual Keybindings
-- =============================================================================

-- Map auto complete of (, ", ', [
vim.keymap.set('v', "<leader>(", "<esc>`>a)<esc>`<i(<esc>", { silent = true, desc = "Wrap in parens" })
vim.keymap.set('v', "<leader>[", "<esc>`>a]<esc>`<i[<esc>", { silent = true, desc = "Wrap in brackets" })
vim.keymap.set('v', "<leader>{", "<esc>`>a}<esc>`<i{<esc>", { silent = true, desc = "Wrap in braces" })
vim.keymap.set('v', '<leader>"', '<esc>`>a"<esc>`<i"<esc>', { silent = true, desc = "Wrap in quotes" })
vim.keymap.set('v', "<leader>'", "<esc>`>a'<esc>`<i'<esc>", { silent = true, desc = "Wrap in single quotes" })
vim.keymap.set('v', "<leader>`", "<esc>`>a`<esc>`<i`<esc>", { silent = true, desc = "Wrap in backticks" })

-- Visual shifting (does not exit Visual mode)
vim.keymap.set('v', '<', '<gv', { silent = true, desc = "Shift left" })
vim.keymap.set('v', '>', '>gv', { silent = true, desc = "Shift right" })

-- =============================================================================
-- Command Line Mode Keybindings
-- =============================================================================

vim.keymap.set('c', '<C-a>', '<Home>', { noremap = false, silent = false })  -- Beginning of line
vim.keymap.set('c', '<C-b>', '<Left>', { noremap = false, silent = false })  -- Backward character
vim.keymap.set('c', '<C-e>', '<End>', { noremap = false, silent = false })   -- End of line
vim.keymap.set('c', '<C-f>', '<Right>', { noremap = false, silent = false }) -- Forward character

-- =============================================================================
-- Insert Keybindings
-- =============================================================================

local lsp_group = vim.api.nvim_create_augroup("LspGroup", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", {
   group = lsp_group,
   callback = function(args)
      local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

      -- Insert mode: completion
      if client:supports_method("textDocument/completion") then
         vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = false })

         vim.keymap.set("i", "<Tab>", function()
            if vim.fn.pumvisible() == 1 then
               return "<C-n>"
            end
            return vim.lsp.completion.get()
         end, { buf = args.buf, expr = true, noremap = true })

         vim.keymap.set("i", "<S-Tab>", function()
            if vim.fn.pumvisible() == 1 then
               return "<C-pp"
            end
            return "<S-Tab>"
         end, { buf = args.buf, expr = true, noremap = true })
      end

      -- Normal mode: LSP navigation/actions
      local function map(key, fn, desc)
         if fn then
            vim.keymap.set("n", key, fn, { buf = args.buf, desc = desc })
         else
            vim.notify(("Missing LSP function for %s"):format(key), vim.log.levels.WARN)
         end
      end

      map("gd", vim.lsp.buf.definition, "Go to definition")
      map("gD", vim.lsp.buf.type_definition, "Go to type definition")
      map("gr", vim.lsp.buf.references, "References")
      map("grn", vim.lsp.buf.rename, "Rename")
      map("gra", vim.lsp.buf.code_action, "Code action")
      map("gri", vim.lsp.buf.implementation, "Implementation")
      map("gO", vim.lsp.buf.document_symbol, "Document symbols")
      map("K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "Hover")
   end,
})
