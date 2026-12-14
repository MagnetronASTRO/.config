return {
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    lazygit = { enabled = true },
    scratch = { enabled = true },
    bigfile = { enabled = true },
    bufdelete = { enabled = true },
    dashboard = {
      preset = {
        header = table.concat({
          [[███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗]],
          [[████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║]],
          [[██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║]],
          [[██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
          [[██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║]],
          [[╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        }, '\n'),
      },
      sections = {
        { section = 'header' },
        { section = 'keys', gap = 1, padding = 1 },
        { icon = ' ', title = 'Recent Files', section = 'recent_files', cwd = true, indent = 2, padding = 1 },
        { section = 'startup' },
      },
    },
    -- explorer = { enabled = true },
    indent = {
      enabled = true,
      animate = { enabled = false },
      indent = { char = '│', hl = 'SnacksIndent' },
      scope = { char = '│', hl = 'SnacksIndentScope' },
    },
    -- input = { enabled = true },
    -- picker = { enabled = true },
    -- notifier = { enabled = true },
    quickfile = { enabled = true },
    notifier = { timeout = 1500, style = 'minimal', width = { min = 20, max = 0.4 } },
    -- scope = { enabled = true },
    -- scroll = { enabled = true },
    -- statuscolumn = { enabled = true },
    -- words = { enabled = true },
  },
  keys = {
    {
      '<leader>ss',
      function()
        Snacks.scratch()
      end,
      desc = 'Toggle Scratch Note',
    },
    {
      '<leader>sd',
      function()
        Snacks.scratch.select()
      end,
      desc = 'Select / Switch Scratch Note',
    },
    -- floating TUIs (replace toggleterm + lazydocker.nvim)
    {
      '<leader>ld',
      function()
        Snacks.terminal('lazydocker', { win = { border = 'rounded' } })
      end,
      desc = 'Open Lazydocker',
    },
    {
      '<leader>ls',
      function()
        Snacks.terminal('lazysql', { win = { border = 'rounded', keys = { q = { 'q', 'hide', mode = 't' } } } })
      end,
      desc = 'Open Lazysql',
    },
    -- lazygit and git keymaps
    -- { "<leader>gg", function() Snacks.lazygit( { cwd = LazyVim.root.git() }) end, desc = "Lazygit (Root Dir)" },
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'Lazygit (cwd)',
    },
    {
      '<leader>gf',
      function()
        Snacks.picker.git_log_file()
      end,
      desc = 'Git Current File History',
    },
    {
      '<leader>gl',
      function()
        Snacks.picker.git_log()
      end,
      desc = 'Git Log',
    },
    {
      '<leader>gL',
      function()
        Snacks.picker.git_log_line()
      end,
      desc = 'Git Log Line',
    },
  },
  config = function(_, opts)
    require('snacks').setup(opts)
    -- Catppuccin Mocha indent colors: Surface1 guide, Blue scope
    vim.api.nvim_set_hl(0, 'SnacksIndent', { fg = '#45475a' })
    vim.api.nvim_set_hl(0, 'SnacksIndentScope', { fg = '#8caaee' })
  end,
}
