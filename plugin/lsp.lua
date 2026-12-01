vim.pack.add {
  'https://github.com/rafamadriz/friendly-snippets',
  {
    src = 'https://github.com/saghen/blink.cmp',
    version = vim.version.range '1.*',
  },
  'https://github.com/mason-org/mason-lspconfig.nvim',
  {
    src = 'https://github.com/mason-org/mason.nvim',
    version = vim.version.range '2.*',
  },
  {
    src = 'https://github.com/neovim/nvim-lspconfig',
    version = vim.version.range '2.*',
  },
  'https://github.com/stevearc/conform.nvim',
  {
    src = 'https://github.com/folke/trouble.nvim',
    version = vim.version.range '3.*',
  },
}

require('blink.cmp').setup {
  completion = {
    menu = {
      auto_show = true,
      draw = {
        columns = {
          { 'label', 'label_description', gap = 1 },
          { 'kind_icon', 'kind', gap = 1 },
        },
      },
    },
    documentation = {
      auto_show = true,
    },
  },
  keymap = {
    preset = 'none',
    ['<Tab>'] = { 'select_next', 'fallback' },
    ['<S-Tab>'] = { 'select_prev', 'fallback' },
    ['<C-\\>'] = { 'show' },
    ['<C-e>'] = { 'hide' },
    ['<CR>'] = { 'accept', 'fallback' },
  },
}

local servers = {
  'ansiblels',
  'astro',
  'bashls',
  'cssls',
  'docker_language_server',
  'docker_compose_language_service',
  'gopls',
  'html',
  'jsonls',
  'lua_ls',
  'pyright',
  'ts_ls',
  'vue_ls',
  'yamlls',
}

require('mason').setup()
require('mason-lspconfig').setup { ensure_installed = servers }

vim.lsp.enable(servers)

vim.diagnostic.config {
  virtual_text = true,
  severity_sort = true,
}

require('conform').setup {
  formatters_by_ft = {
    lua = { 'stylua' },
    sh = { 'shfmt' },
    python = { 'ruff_fix', 'ruff_format', 'ruff_organize_imports' },
    toml = { 'taplo' },
    yaml = { 'yamlfmt' },
    docker = { 'dockerfmt' },
  },
  default_format_opts = {
    lsp_format = 'fallback',
  },
}
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

local has_ts, trouble_ts = pcall(require, 'trouble.view.treesitter')
if has_ts then
  trouble_ts.setup = function() end
end
require('trouble').setup {
  focus = true,
  modes = {
    lsp_definitions = {
      win = {
        position = 'right',
        size = 80,
      },
    },
  },
}

vim.keymap.set('n', '<leader>m', '<cmd>Mason<CR>', { desc = 'Mason Menu' })
vim.keymap.set('', '<leader>d', function()
  require('conform').format { async = true }
end, { desc = 'Format' })
vim.keymap.set(
  'n',
  '<leader>tx',
  '<cmd>Trouble diagnostics toggle<CR>',
  { desc = 'Diagnostics' }
)
vim.keymap.set(
  'n',
  '<leader>tX',
  '<cmd>Trouble diagnostics toggle filter.buf=0<CR>',
  { desc = 'Buffer Diagnostics' }
)
vim.keymap.set(
  'n',
  'td',
  '<cmd>Trouble lsp_definitions toggle<CR>',
  { desc = 'LSP Definitions' }
)
