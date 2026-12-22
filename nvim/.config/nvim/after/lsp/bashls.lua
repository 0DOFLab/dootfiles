-- =============================================================================
-- ┏┓ ┏━┓┏━┓╻ ╻
-- ┣┻┓┣━┫┗━┓┣━┫
-- ┗━┛╹ ╹┗━┛╹ ╹
-- =============================================================================

local server = require("util.lsp_servers").LSP_SERVER_TBL

return {
   cmd = { server.bashls, "start" },
   filetypes = { "sh", "bash", "zsh" },
   root_markers = { ".git", "Makefile", "Dockerfile" },
   settings = {
      bashIde = {
         glob = true,
         completeWhileTyping = true,
         logLevel = "Warning",
         linting = {
            enabled = true,
            tool = "shellcheck",
         },
      },
   },
}
