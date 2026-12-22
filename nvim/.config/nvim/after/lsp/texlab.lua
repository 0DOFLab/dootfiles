-- =============================================================================
-- ╻  ┏━┓╺┳╸┏━╸╻ ╻
-- ┃  ┣━┫ ┃ ┣╸ ┏╋┛
-- ┗━╸╹ ╹ ╹ ┗━╸╹ ╹
-- =============================================================================

local server = require("util.lsp_servers").LSP_SERVER_TBL

return {
   cmd = { server.texlab },
   filetypes = { "tex", "plaintex", "bib" },
   root_markers = { ".git", ".latexmkrc", "latexmkrc", ".texlabroot", "Tectonic.toml" },
   settings = {
      texlab = {
         build = {
            executable = "latexmk",
            args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f" },
            onSave = true,
            autoClean = true,  -- remove aux/log/out files after successful build
         },
         forwardSearch = {
            executable = "zathura",  -- or "evince", "okular", "pdf-viewer"
            args = { "--synctex-forward", "%l", "%f", "%p" },
         },
         chktex = {
            onOpenAndSave = true,
            onEdit = false,
         },
         latexFormatter = "latexindent",
         latexindent = {
            modifyLineBreaks = false,
         },
         bibtexFormatter = "texlab",
         diagnosticsDelay = 300,
      },
   },
}   
