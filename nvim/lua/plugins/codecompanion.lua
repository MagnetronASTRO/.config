return {
  'olimorris/codecompanion.nvim',
  version = '*',
  dependencies = { 'nvim-lua/plenary.nvim' },
  cmd = { 'CodeCompanion', 'CodeCompanionChat', 'CodeCompanionActions', 'CodeCompanionCmd' },
  keys = {
    { '<leader>aa', '<cmd>CodeCompanionChat Toggle<cr>', desc = 'AI: toggle chat' },
    { '<leader>aa', '<cmd>CodeCompanionChat Add<cr>', mode = 'v', desc = 'AI: add selection to chat' },
    { '<leader>ae', ':CodeCompanion ', mode = { 'n', 'v' }, desc = 'AI: inline edit' },
    { '<leader>ap', '<cmd>CodeCompanionActions<cr>', mode = { 'n', 'v' }, desc = 'AI: actions' },
  },
  opts = {
    adapters = {
      http = {
        lm_studio = function()
          return require('codecompanion.adapters').extend('openai_compatible', {
            formatted_name = 'LM Studio',
            env = {
              url = 'http://10.10.10.11:1234',
              api_key = 'lm-studio',
            },
            schema = {
              model = { default = 'deepseek/deepseek-r1-0528-qwen3-8b' },
              temperature = { default = 0.6 },
            },
          })
        end,
      },
    },
    interactions = {
      chat = { adapter = 'lm_studio' },
      inline = { adapter = 'lm_studio' },
      cmd = { adapter = 'lm_studio' },
    },
  },
}
