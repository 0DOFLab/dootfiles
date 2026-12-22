-- =============================================================================
-- ╻  ┏━┓┏━┓
-- ┃  ┗━┓┣━┛
-- ┗━╸┗━┛╹
-- =============================================================================

require("util.functions")
local lua_cfg = require("util.lsp_servers")

-- -----------------------------------------------------------------------------
-- Logging
-- -----------------------------------------------------------------------------

-- vim.lsp.log.set_level("error")
-- Cap LSP log at 10 MB on startup
local log_file = vim.lsp.log.get_filename()
local stat = vim.uv.fs_stat(log_file)
if stat and stat.size > 10 * 1024 * 1024 then
   vim.uv.fs_unlink(log_file)
end

-- -----------------------------------------------------------------------------
-- Base Configuration
-- -----------------------------------------------------------------------------

vim.lsp.config('*', {
   root_markers = { '.git' },

   capabilities = vim.lsp.protocol.make_client_capabilities(),

   flags = {
      debounce_text_changes = 150,
   },
})

-- -----------------------------------------------------------------------------
-- Enable Servers
-- -----------------------------------------------------------------------------
vim.lsp.enable(vim.tbl_keys(lua_cfg.LSP_SERVER_TBL))

-- -----------------------------------------------------------------------------
-- Diagnostics
-- -----------------------------------------------------------------------------
vim.diagnostic.config({
   virtual_lines = {
      current_line = true,
   },
})
