vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then
        vim.cmd.packadd 'nvim-treesitter'
      end
      vim.cmd 'TSUpdate'
    end
  end,
})

vim.pack.add {
  'https://github.com/HiPhish/rainbow-delimiters.nvim',
  { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
  'https://github.com/lukas-reineke/indent-blankline.nvim',
  {
    src = 'https://github.com/numToStr/Comment.nvim',
    version = vim.version.range '0.8.*',
  },
  'https://github.com/windwp/nvim-autopairs',
  {
    src = 'https://github.com/lewis6991/gitsigns.nvim',
    version = vim.version.range '1.*',
  },
}

local nvim_treesitter = require 'nvim-treesitter'
nvim_treesitter.setup {
  install_dir = vim.fn.stdpath 'data' .. '/site',
}
nvim_treesitter.install {
  'python',
  'vue',
  'html',
  'bash',
  'javascript',
  'json',
  'lua',
  'dockerfile',
  'yaml',
  'markdown',
  'markdown_inline',
  'query',
  'vim',
  'vimdoc',
  'gitcommit',
  'gitignore',
}

require('ibl').setup {
  scope = { enabled = false },
}

require('Comment').setup()

require('nvim-autopairs').setup {
  check_ts = true,
  ts_config = {
    lua = { 'string' },
    javascript = { 'template_string' },
    java = false,
  },
}

require('gitsigns').setup()
