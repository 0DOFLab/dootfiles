return {
   --- LSP server identifier → binary name
   --- @type table<string, string>
   LSP_SERVER_TBL = {
      clangd = 'clangd',
      pylsp = 'pylsp',
      lua_ls = 'lua-language-server',
      bashls = 'bash-language-server',
      texlab = 'texlab',
   },
}
