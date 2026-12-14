-- Highlight, edit, and navigate code. `main` branch: highlighting/folds come from Neovim itself,
-- this plugin installs parsers + queries and provides indentexpr. Needs tree-sitter-cli (brew).
local ensure_installed = {
  'lua', 'php', 'python', 'javascript', 'typescript', 'vimdoc', 'vim', 'regex', 'sql',
  'dockerfile', 'toml', 'json', 'java', 'groovy', 'go', 'gitignore', 'graphql', 'yaml',
  'make', 'cmake', 'markdown', 'markdown_inline', 'bash', 'tsx', 'css', 'html',
}

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false, -- does not support lazy-loading
  build = ':TSUpdate',
  config = function()
    local ts = require 'nvim-treesitter'
    ts.install(ensure_installed) -- async, no-op when already installed

    local available -- filled on first use, for auto-install
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
      callback = function(args)
        local buf, ft = args.buf, args.match
        local function start()
          if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf) then
            return false
          end
          if ft == 'ruby' then
            vim.bo[buf].syntax = 'on' -- ruby indent rules rely on vim regex syntax
          else
            vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
          return true
        end
        if start() then
          return
        end
        -- auto-install parsers for languages not installed yet
        local lang = vim.treesitter.language.get_lang(ft)
        available = available or ts.get_available()
        if lang and vim.tbl_contains(available, lang) then
          ts.install(lang):await(function()
            vim.schedule(start)
          end)
        end
      end,
    })
  end,
}
