return {
  {
    'nvim-lualine/lualine.nvim',
    dependencies = 'nvim-tree/nvim-web-devicons',
    event = 'VeryLazy',
    config = function()
      require 'plugins.config.lualine'
    end,
  },
  {
    'ibhagwan/fzf-lua',
    dependencies = 'nvim-tree/nvim-web-devicons',
    keys = {
      { '<leader>ff', '<cmd>FzfLua files<CR>', 'Find files' },
      { '<leader>fb', '<cmd>FzfLua buffers<CR>', 'Find buffers' },
      { '<leader>fg', '<cmd>FzfLua live_grep<CR>', 'Livre grep' },
      -- git
      { '<leader>gs', '<cmd>FzfLua git_status<CR>', 'Git status' },
      { '<leader>gd', '<cmd>FzfLua git_diff<CR>', 'Git diff' },
      { '<leader>gc', '<cmd>FzfLua git_commits<CR>', 'Git commits' },
      { '<leader>gx', '<cmd>FzfLua git_bcommits<CR>', 'Git buffer commits' },
      { '<leader>gt', '<cmd>FzfLua git_tags<CR>', 'Git tags' },
      { '<leader>gb', '<cmd>FzfLua git_branches<CR>', 'Git branches' },
    },
  },
  {
    'folke/which-key.nvim',
    version = 'v3.*',
    event = 'VeryLazy',
    opts = {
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
          -- Mini files
          { '<leader>e', desc = 'File explorer' },
          -- trouble
          { '<leader>t', group = 'Lsp' },
          { '<leader>tx', desc = 'Project diagnostics' },
          { '<leader>tX', desc = 'Buffer diagnostics' },
          -- others
          { '<leader>l', desc = 'Lazy' },
          { '<leader>d', desc = 'Format' },
        },
      },
    },
  },
  {
    'stevearc/oil.nvim',
    version = 'v2.15.*',
    dependencies = 'nvim-tree/nvim-web-devicons',
    keys = {
      { '<leader>e', '<cmd>Oil<CR>', 'Oil files' }
    },
    config = function()
      require('oil').setup({
        view_options = {
          is_hidden_file = function(name, _)
            return name == '.git'
          end
        },
        keymaps = {
          ['<leader>e'] = { 'actions.close', mode = 'n' }
        }
      })
    end
  },
  { 'nvim-tree/nvim-web-devicons', lazy = true },
}
