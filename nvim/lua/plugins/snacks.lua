return {
  indent = { animate = { enabled = false } },
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    lazygit = { enabled = true },
    scratch = { enabled = true },
    bigfile = { enabled = true },
    -- dashboard = { enabled = true },
    -- explorer = { enabled = true },
    indent = {
      animate = { enabled = false },
      indent = { char = '│', hl = 'SnacksIndent' },
      scope = { char = '│', hl = 'SnacksIndentScope' },
    },
    -- input = { enabled = true },
    -- picker = { enabled = true },
    -- notifier = { enabled = true },
    quickfile = { enabled = true },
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
