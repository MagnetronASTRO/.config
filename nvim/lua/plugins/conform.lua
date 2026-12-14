return {
  'stevearc/conform.nvim',
  lazy = true,
  event = { 'BufReadPre', 'BufNewFile' },
  config = function()
    local conform = require 'conform'

    conform.setup {
      formatters_by_ft = {
        php = { 'php' },
        lua = { 'stylua' },
        sh = { 'shfmt' },
        bash = { 'shfmt' },
        html = { 'prettier' },
        json = { 'prettier' },
        yaml = { 'prettier' },
        markdown = { 'prettier' },
      },
      -- php is formatted on demand only, as before (php-cs-fixer rewrites files in place)
      format_on_save = function(bufnr)
        if vim.bo[bufnr].filetype == 'php' then
          return
        end
        return { timeout_ms = 1000, lsp_format = 'fallback' }
      end,
      notify_on_error = true,
      formatters = {
        shfmt = { prepend_args = { '-i', '4' } },
        php = {
          command = 'php-cs-fixer',
          args = {
            'fix',
            '--rules=@PSR12',
            '$FILENAME',
            -- '--config=/your/path/to/config/file/[filename].php',
            -- '--allow-risky=yes', -- if you have risky stuff in config, if not you dont need it.
          },
          stdin = false,
        },
      },
    }
  end,
}
