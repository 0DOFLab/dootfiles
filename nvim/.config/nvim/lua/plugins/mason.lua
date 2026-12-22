-- =============================================================================
-- ┏┳┓┏━┓┏━┓┏━┓┏┓╻
-- ┃┃┃┣━┫┗━┓┃ ┃┃┗┫
-- ╹ ╹╹ ╹┗━┛┗━┛╹ ╹
-- =============================================================================
return {
   {
      'mason-org/mason.nvim',
      config = true,
   },
   {
      'mason-org/mason-lspconfig.nvim',
      dependencies = { 'mason-org/mason.nvim', 'neovim/nvim-lspconfig' },
      config = function()
         require('mason-lspconfig').setup({
            ensure_installed = {
               'clangd',
               'pylsp',
               'lua_ls',
               'bashls',
               'texlab',
            },
         })
      end,
   },
}
