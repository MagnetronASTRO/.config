return {
  'iamcco/markdown-preview.nvim',
  cmd = { 'MarkdownPreviewToggle', 'MarkdownPreview', 'MarkdownPreviewStop' },
  ft = { 'markdown' },
  build = function()
    vim.fn['mkdp#util#install']()
  end,
  keys = {
    { '<leader>nm', '<cmd>MarkdownPreviewToggle<CR>', desc = 'Notes: [M]arkdown preview' },
  },
  config = function()
    vim.g.mkdp_auto_close = 1
    vim.g.mkdp_theme = 'dark'
  end,
}
