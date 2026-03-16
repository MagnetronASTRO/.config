return {
  'kristijanhusak/vim-dadbod-ui',
  dependencies = {
    { 'tpope/vim-dadbod', lazy = true },
    { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = true },
  },
  cmd = {
    'DBUI',
    'DBUIToggle',
    'DBUIAddConnection',
    'DBUIFindBuffer',
  },
  keys = {
    { '<leader>Du', '<cmd>DBUIToggle<CR>', desc = '[D]B [U]I Toggle' },
    { '<leader>Da', '<cmd>DBUIAddConnection<CR>', desc = '[D]B [A]dd Connection' },
    { '<leader>Df', '<cmd>DBUIFindBuffer<CR>', desc = '[D]B [F]ind Buffer' },
  },
  init = function()
    vim.g.db_ui_use_nerd_fonts = 1
    vim.g.db_ui_save_location = vim.fn.stdpath 'data' .. '/db_ui'
    vim.g.db_ui_show_database_icon = 1
    vim.g.db_ui_execute_on_save = 0
  end,
}
