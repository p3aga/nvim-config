local servers = require 'plugins.config.lsp.servers'

vim.lsp.enable(servers)

vim.diagnostic.config {
  virtual_text = true,
  severity_sort = true,
}

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim' },
      },
    },
  },
})
