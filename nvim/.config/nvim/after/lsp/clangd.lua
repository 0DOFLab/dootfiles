-- ============================================================================
-- ┏━╸ ╻┏━╸ ╻  ╻
-- ┃  ┏┛┃  ╺╋╸╺╋╸
-- ┗━╸╹ ┗━╸ ╹  ╹
-- =============================================================================
local servers = require("util.lsp_servers").LSP_SERVER_TBL

return {
   cmd = {
      servers.clangd,
      "--background-index",
      "--clang-tidy",
      "--header-insertion=iwyu",
      "--completion-style=detailed",
      "--function-arg-placeholders",
      "--pch-storage=memory",
      "--log=error",
   },
   filetypes = { "c", "cpp" },
   root_markers = { "compile_commands.json", ".clangd", "CMakeLists.txt", "Makefile", ".git" },
   workspace_required = true,
   init_options = {
      fallbackFlags = { "-std=c++17" },
   },
}
