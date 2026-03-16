return {
  'akinsho/toggleterm.nvim',
  optional = true, -- already loaded by lazydocker.nvim
  keys = {
    {
      '<leader>ls',
      function()
        local Terminal = require('toggleterm.terminal').Terminal
        local lazysql = Terminal:new {
          cmd = 'lazysql',
          direction = 'float',
          float_opts = { border = 'curved' },
          hidden = true,
          on_open = function(term)
            vim.keymap.set('t', 'q', function()
              term:toggle()
            end, { buffer = term.bufnr, desc = 'Close lazysql' })
          end,
        }
        lazysql:toggle()
      end,
      desc = 'Open Lazysql',
    },
  },
}
