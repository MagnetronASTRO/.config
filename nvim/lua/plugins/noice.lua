return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  keys = {
    { '<leader>un', function() require('noice').cmd 'dismiss' end, desc = 'Notifications: dismiss all' },
    { '<leader>uh', '<cmd>Noice history<cr>', desc = 'Notifications: history' },
    {
      '<leader>uN',
      function()
        vim.g.notify_quiet = not vim.g.notify_quiet
        require('noice').cmd 'dismiss'
        vim.api.nvim_echo({ { 'Notifications ' .. (vim.g.notify_quiet and 'off (errors still shown)' or 'on') } }, false, {})
      end,
      desc = 'Notifications: toggle on/off',
    },
  },
  dependencies = {
    -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
    'MunifTanjim/nui.nvim',
    -- popups are drawn by snacks.notifier (see snacks.lua), noice prefers it over nvim-notify
  },
  config = function()
    require('noice').setup {
      lsp = {
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ['vim.lsp.util.convert_input_to_markdown_lines'] = true,
          ['vim.lsp.util.stylize_markdown'] = true,
        },
      },
      routes = {
        -- quiet mode (<leader>uN): drop everything except errors
        {
          filter = {
            any = { { event = 'msg_show' }, { event = 'notify' } },
            cond = function() return vim.g.notify_quiet end,
            ['not'] = { error = true },
          },
          opts = { skip = true },
        },
        -- routine editing feedback goes to the small corner text instead of a popup
        {
          filter = {
            event = 'msg_show',
            any = {
              { find = '%d+L, %d+B' }, -- written
              { find = '; after #%d+' }, -- undo/redo
              { find = '; before #%d+' },
              { find = '%d+ lines yanked' },
              { find = '%d+ fewer lines' },
              { find = '%d+ more lines' },
              { find = '%d+ lines? [<>]ed' }, -- indented
              { find = '%d+ substitutions? on' },
            },
          },
          view = 'mini',
        },
      },
      -- you can enable a preset for easier configuration
      presets = {
        bottom_search = true, -- use a classic bottom cmdline for search
        command_palette = true, -- position the cmdline and popupmenu together
        long_message_to_split = true, -- long messages will be sent to a split
        inc_rename = false, -- enables an input dialog for inc-rename.nvim
        lsp_doc_border = false, -- add a border to hover docs and signature help
      },
    }
  end,
}
