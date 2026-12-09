return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config

  opts = {
    explorer = {},
    notifier = {
      timeout = 3000,
      style = 'minimal',
    },
    terminal = {},
    words = {},
    image = {},
    input = {},
    indent = {},
    styles = {
      notification = {
        wo = { wrap = true },
      },
    },
  },
  keys = {
    {
      ']]',
      function()
        Snacks.words.jump(vim.v.count1, true)
      end,
      desc = 'Next reference',
    },
    {
      '[[',
      function()
        Snacks.words.jump(-vim.v.count1, true)
      end,
      desc = 'Previous reference',
    },
    {
      '<A-space>',
      function()
        Snacks.terminal()
      end,
      mode = { 'n', 't' },
      desc = 'Toggle terminal',
    },
    {
      '<A-i>',
      function()
        Snacks.terminal(nil, { win = { position = 'float' } })
      end,
      desc = 'Toggle floating terminal',
    },
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'Lazygit',
    },
    {
      '<leader>n',
      function()
        Snacks.notifier.show_history()
      end,
      desc = 'Notification History',
    },
  },
  init = function()
    -- LSP progress via notifier (ex fidget), from snacks notifier docs
    vim.api.nvim_create_autocmd('LspProgress', {
      ---@param ev {data: {client_id: integer, params: lsp.ProgressParams}}
      callback = function(ev)
        local spinner = { '⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏' }
        vim.notify(vim.lsp.status(), 'info', {
          id = 'lsp_progress',
          title = 'LSP Progress',
          opts = function(notif)
            notif.icon = ev.data.params.value.kind == 'end' and ' ' or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
          end,
        })
      end,
    })
  end,
}
