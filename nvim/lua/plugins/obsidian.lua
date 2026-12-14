return {
  'obsidian-nvim/obsidian.nvim',
  version = '*',
  event = {
    'BufReadPre ' .. vim.fn.expand '~' .. '/notes/*.md',
    'BufNewFile ' .. vim.fn.expand '~' .. '/notes/*.md',
  },
  keys = { '<leader>nn', '<leader>nf', '<leader>nq', '<leader>nb', '<leader>nt', '<leader>nd', '<leader>nl' },
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    require('obsidian').setup {
      legacy_commands = false, -- `:Obsidian <sub>` style only
      workspaces = {
        { name = 'notes', path = '~/notes' },
      },

      -- New notes go to inbox by default; our custom picker overrides this
      notes_subdir = 'inbox',

      -- Filename: YYYY-MM-DD-slugified-title
      note_id_func = function(title)
        local slug = ''
        if title ~= nil then
          slug = title:gsub(' ', '-'):gsub('[^A-Za-z0-9-]', ''):lower()
        else
          for _ = 1, 4 do
            slug = slug .. string.char(math.random(65, 90))
          end
        end
        return os.date '%Y-%m-%d' .. '-' .. slug
      end,

      frontmatter = {
        func = function(note)
          local out = { id = note.id, aliases = note.aliases, tags = note.tags }
          if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
            for k, v in pairs(note.metadata) do
              out[k] = v
            end
          end
          return out
        end,
      },

      templates = {
        folder = 'templates',
        date_format = '%Y-%m-%d',
        time_format = '%H:%M',
      },

      completion = { min_chars = 2 },

      -- Disable built-in UI — render-markdown.nvim handles rendering
      ui = { enable = false },
    }

    -- Category picker → new note
    local function new_note_in_category()
      local vault = vim.fn.expand '~/notes'
      local dirs = {}
      local handle = vim.uv.fs_scandir(vault)
      if handle then
        while true do
          local name, type = vim.uv.fs_scandir_next(handle)
          if not name then
            break
          end
          if type == 'directory' and not name:match '^%.' and name ~= 'templates' then
            table.insert(dirs, name)
          end
        end
      end
      table.sort(dirs)
      table.insert(dirs, '+ New category')

      vim.ui.select(dirs, { prompt = 'Category:' }, function(choice)
        if not choice then
          return
        end
        if choice == '+ New category' then
          vim.ui.input({ prompt = 'Category name: ' }, function(input)
            if not input or input == '' then
              return
            end
            vim.fn.mkdir(vault .. '/' .. input, 'p')
            vim.cmd('Obsidian new ' .. input .. '/')
          end)
        else
          vim.cmd('Obsidian new ' .. choice .. '/')
        end
      end)
    end

    -- <leader>n group
    vim.keymap.set('n', '<leader>nn', new_note_in_category, { desc = 'Notes: [N]ew note' })
    vim.keymap.set('n', '<leader>nf', '<cmd>Obsidian search<CR>', { desc = 'Notes: [F]ind' })
    vim.keymap.set('n', '<leader>nq', '<cmd>Obsidian quick_switch<CR>', { desc = 'Notes: [Q]uick switch' })
    vim.keymap.set('n', '<leader>nb', '<cmd>Obsidian backlinks<CR>', { desc = 'Notes: [B]acklinks' })
    vim.keymap.set('n', '<leader>nt', '<cmd>Obsidian tags<CR>', { desc = 'Notes: [T]ags' })
    vim.keymap.set('n', '<leader>nd', '<cmd>Obsidian today<CR>', { desc = 'Notes: [D]aily note' })
    vim.keymap.set('n', '<leader>nl', '<cmd>Obsidian links<CR>', { desc = 'Notes: [L]inks in file' })

    -- Buffer-local maps (active inside notes vault)
    vim.api.nvim_create_autocmd('BufEnter', {
      pattern = vim.fn.expand '~/notes/' .. '**/*.md',
      callback = function()
        vim.keymap.set('n', 'gf', function()
          return require('obsidian.api').cursor_link() and '<cmd>Obsidian follow_link<CR>' or 'gf'
        end, { noremap = false, expr = true, buffer = true, desc = 'Notes: Follow link' })
        vim.keymap.set('n', '<leader>nc', '<cmd>Obsidian toggle_checkbox<CR>', { buffer = true, desc = 'Notes: Toggle [C]heckbox' })
      end,
    })
  end,
}
