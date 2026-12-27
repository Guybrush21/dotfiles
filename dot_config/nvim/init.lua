if vim.g.vscode then
  require 'wally.options'
  require 'wally.remap'
else
  require 'wally.options'
  require 'wally.remap'

  vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function()
      vim.highlight.on_yank()
    end,
  })

  require 'wally.plugins.lazy'
  require('lualine').setup()

  vim.cmd 'colorscheme tokyonight'

  vim.lsp.enable {
    'astro',
    'yamlls',
    -- "vtsls",
    'html',
    'cssls',
    'tailwindcss',
    'eslint',
    'lua_ls',
    -- 'roslyn_ls', --enabled by the plugin
    'angularls',
    'svelte',
    'tsc',
    -- 'rust_analyzer', --started by rustaceanvim
  }

  vim.api.nvim_create_autocmd('FileType', {
    pattern = {
      'lua',
      'typescript',
      'javascript',
      'c_sharp',
      'svelte',
      'astro',
      'html',
      'css',
      'scss',
      'json',
      'yaml',
      'markdown',
      'rust',
      'python',
      'bash',
      'dockerfile',
      'toml',
    },
    callback = function()
      vim.treesitter.start()
    end,
  })
end
