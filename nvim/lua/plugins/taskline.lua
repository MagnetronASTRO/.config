return {
  'akinsho/toggleterm.nvim',
  optional = true,
  keys = {
    {
      '<leader>ll',
      function()
        local Terminal = require('toggleterm.terminal').Terminal
        local taskline = Terminal:new {
          cmd = 'tl',
          direction = 'float',
          float_opts = { border = 'curved' },
          hidden = true,
          on_open = function(term)
            vim.keymap.set('t', 'q', function()
              term:toggle()
            end, { buffer = term.bufnr, desc = 'Close Taskline' })
          end,
        }
        taskline:toggle()
      end,
      desc = 'Open Taskline',
    },
  },
}
