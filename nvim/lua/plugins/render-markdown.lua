return {
  'MeanderingProgrammer/render-markdown.nvim',
  ft = { 'markdown', 'codecompanion' },
  opts = {
    file_types = { 'markdown', 'codecompanion' },
    heading = {
      sign = false,
      icons = { '󰉫 ', '󰉬 ', '󰉭 ', '󰉮 ', '󰉯 ', '󰉰 ' },
    },
    checkbox = {
      unchecked = { icon = '󰄱 ' },
      checked = { icon = '󰄵 ', scope_highlight = '@markup.strikethrough' },
      custom = {
        todo = { raw = '[-]', rendered = '󰥔 ', highlight = 'RenderMarkdownTodo' },
      },
    },
    bullet = { icons = { '●', '○', '◆', '◇' } },
    code = { sign = false, width = 'block', right_pad = 1 },
    dash = { icon = '─', highlight = 'RenderMarkdownDash' },
  },
}
