-- =============================================================================
-- ┏━┓╻ ╻╺┳╸╻ ╻┏━┓┏┓╻
-- ┣━┛┗┳┛ ┃ ┣━┫┃ ┃┃┗┫
-- ╹   ╹  ╹ ╹ ╹┗━┛╹ ╹
-- =============================================================================
local server = require("util.lsp_servers").LSP_SERVER_TBL

return {
   cmd = { server.pylsp },
   filetypes = { "python" },
   root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".venv", "venv", "tox.ini", "Pipfile", ".git" },
   settings = {
      pylsp = {
         plugins = {
            pycodestyle = {
               enabled = true,
               maxLineLength = 120,
            },
            pyflakes = {
               enabled = true,
            },
            mypy = {
               enabled = true,
               executable = "mypy",
               flagExtraArgs = { "--ignore-missing-imports" },
            },
         },
      },
   },
}
