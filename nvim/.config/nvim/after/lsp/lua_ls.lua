-- =============================================================================
-- ╻  ╻ ╻┏━┓
-- ┃  ┃ ┃┣━┫
-- ┗━╸┗━┛╹ ╹
-- =============================================================================

local server = require("util.lsp_servers").LSP_SERVER_TBL

return {
   cmd = { server.lua_ls },
   filetypes = { 'lua' },
   root_markers = { '.luarc.json', '.luarc.jsonc', '.luacheckrc', '.git' },
   settings = {
      Lua = {
         runtime = {
            version = 'LuaJIT',
         },
         diagnostics = {
            globals = { 'vim' },
         },
         workspace = {
            checkThirdParty = false,
            library = { vim.env.VIMRUNTIME },
         },
      },
   },
}
