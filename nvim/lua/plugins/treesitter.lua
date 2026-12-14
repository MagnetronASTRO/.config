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

    -- Parsers built by the old `master` branch stay in the plugin folder after switching branches.
    -- They are on the runtimepath, so they load without `main`'s queries and leave buffers uncolored.
    local stale = vim.fn.stdpath 'data' .. '/lazy/nvim-treesitter/parser'
    if vim.uv.fs_stat(stale) then
      vim.fn.delete(stale, 'rf')
      vim.fn.delete(stale .. '-info', 'rf')
      vim.notify('nvim-treesitter: removed old master-branch parsers, reinstalling for main', vim.log.levels.WARN)
    end

    if vim.fn.executable 'tree-sitter' == 0 then
      vim.notify('nvim-treesitter: tree-sitter CLI missing, parsers cannot be built. Run: brew install tree-sitter-cli', vim.log.levels.ERROR)
    else
      ts.install(ensure_installed) -- async, no-op when already installed
    end

    local available -- filled on first use, for auto-install
    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
      callback = function(args)
        local buf, ft = args.buf, args.match
        local function start()
          if not vim.api.nvim_buf_is_valid(buf) then
            return false
          end
          -- treesitter.start() turns regex syntax off; only do it when there are highlights to replace it
          local lang = vim.treesitter.language.get_lang(ft)
          local ok, query = pcall(vim.treesitter.query.get, lang, 'highlights')
          if not (ok and query) or not pcall(vim.treesitter.start, buf) then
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
        if lang and vim.fn.executable 'tree-sitter' == 1 and vim.tbl_contains(available, lang) then
          ts.install(lang):await(function()
            vim.schedule(start)
          end)
        end
      end,
    })
  end,
}
