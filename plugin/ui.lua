vim.pack.add {
  'https://github.com/nvim-tree/nvim-web-devicons',
  'https://github.com/ibhagwan/fzf-lua',
  {
    src = 'https://github.com/folke/which-key.nvim',
    version = vim.version.range '3.*',
  },
  {
    src = 'https://github.com/stevearc/oil.nvim',
    version = vim.version.range '2.15.*',
  },
}

require('which-key').setup {
  preset = 'helix',
  icons = {
    mappings = false,
  },
  spec = {
    {
      mode = { 'n' },
      { '<leader>w', desc = 'Write' },
      { '<leader>q', desc = 'Quit' },
      -- fzf-lua
      { '<leader>f', group = 'Find/files' },
      { '<leader>ff', desc = 'Find files' },
      { '<leader>fg', desc = 'Live grep' },
      { '<leader>fb', desc = 'List buffers' },
      -- fzf-lua (git)
      { '<leader>g', group = 'Git' },
      { '<leader>gs', desc = 'Git status' },
      { '<leader>gd', desc = 'Git diff' },
      { '<leader>gc', desc = 'Git commits' },
      { '<leader>gx', desc = 'Git buffer commits' },
      { '<leader>gt', desc = 'Git tags' },
      { '<leader>gb', desc = 'Git branches' },
      -- Oil files
      { '<leader>e', desc = 'File explorer' },
      -- trouble
      { '<leader>t', group = 'Lsp' },
      { '<leader>tx', desc = 'Project diagnostics' },
      { '<leader>tX', desc = 'Buffer diagnostics' },
      -- others
      { '<leader>m', desc = 'Mason' },
      { '<leader>d', desc = 'Format' },
    },
  },
}

require('oil').setup {
  view_options = {
    is_hidden_file = function(name, _)
      return name == '.git'
    end,
  },
  keymaps = {
    ['<leader>e'] = { 'actions.close', mode = 'n' },
  },
}

vim.keymap.set('n', '<leader>ff', '<cmd>FzfLua files<CR>', { desc = 'Find files' })
vim.keymap.set('n', '<leader>fb', '<cmd>FzfLua buffers<CR>', { desc = 'Find buffers' })
vim.keymap.set('n', '<leader>fg', '<cmd>FzfLua live_grep<CR>', { desc = 'Live grep' })
vim.keymap.set('n', '<leader>gs', '<cmd>FzfLua git_status<CR>', { desc = 'Git status' })
vim.keymap.set('n', '<leader>gd', '<cmd>FzfLua git_diff<CR>', { desc = 'Git diff' })
vim.keymap.set(
  'n',
  '<leader>gc',
  '<cmd>FzfLua git_commits<CR>',
  { desc = 'Git commits' }
)
vim.keymap.set(
  'n',
  '<leader>gx',
  '<cmd>FzfLua git_bcommits<CR>',
  { desc = 'Git buffer commits' }
)
vim.keymap.set('n', '<leader>gt', '<cmd>FzfLua git_tags<CR>', { desc = 'Git tags' })
vim.keymap.set(
  'n',
  '<leader>gb',
  '<cmd>FzfLua git_branches<CR>',
  { desc = 'Git branches' }
)

vim.keymap.set('n', '<leader>e', '<cmd>Oil<CR>', { desc = 'Oil files' })
