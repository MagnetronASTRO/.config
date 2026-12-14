return {
  'mfussenegger/nvim-dap',
  keys = { '<leader>db', '<leader>dB', '<leader>dc', '<leader>di', '<leader>do', '<leader>dO', '<leader>dt', '<leader>du' },
  dependencies = {
    -- DAP UI - shows variables, call stack, breakpoints, console panes
    { 'rcarriga/nvim-dap-ui', dependencies = { 'nvim-neotest/nvim-nio' } },
    -- Auto-install DAP adapters via Mason
    'mason-org/mason.nvim',
    'jay-babu/mason-nvim-dap.nvim',
    -- Inline variable values while stepping
    'theHamsta/nvim-dap-virtual-text',
  },
  config = function()
    local dap = require 'dap'
    local dapui = require 'dapui'

    require('mason-nvim-dap').setup {
      ensure_installed = { 'php' },
      automatic_installation = true,
    }

    require('nvim-dap-virtual-text').setup {}

    -- PHP adapter - uses php-debug-adapter installed by Mason
    dap.adapters.php = {
      type = 'executable',
      command = 'node',
      args = { vim.fn.stdpath 'data' .. '/mason/packages/php-debug-adapter/extension/out/phpDebug.js' },
    }

    -- All configs use request='launch' which means "listen for Xdebug to connect in".
    -- nvim-dap resolves ${workspaceFolder} as vim.fn.getcwd().
    -- Docker: Xdebug inside the container must reach the host via host.docker.internal.
    dap.configurations.php = {
      {
        -- docker-compose env: XDEBUG_CONFIG: client_host=host.docker.internal
        type = 'php',
        request = 'launch',
        name = 'Docker: Laravel',
        port = 9003,
        pathMappings = {
          ['/var/www/html'] = '${workspaceFolder}',
        },
      },
      {
        type = 'php',
        request = 'launch',
        name = 'Docker: PHP app',
        port = 9003,
        pathMappings = {
          ['/app'] = '${workspaceFolder}',
        },
      },
      {
        -- Local PHP via Homebrew - no path mapping needed
        type = 'php',
        request = 'launch',
        name = 'Local PHP',
        port = 9003,
      },
    }

    -- Open/close DAP UI automatically when debugging starts/ends
    dap.listeners.after.event_initialized['dapui_config'] = dapui.open
    dap.listeners.before.event_terminated['dapui_config'] = dapui.close
    dap.listeners.before.event_exited['dapui_config'] = dapui.close

    dapui.setup()

    -- Keymaps
    vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, { desc = '[D]ebug: Toggle [B]reakpoint' })
    vim.keymap.set('n', '<leader>dB', function()
      dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ')
    end, { desc = '[D]ebug: Conditional [B]reakpoint' })
    vim.keymap.set('n', '<leader>dc', dap.continue, { desc = '[D]ebug: [C]ontinue' })
    vim.keymap.set('n', '<leader>di', dap.step_into, { desc = '[D]ebug: Step [I]nto' })
    vim.keymap.set('n', '<leader>do', dap.step_over, { desc = '[D]ebug: Step [O]ver' })
    vim.keymap.set('n', '<leader>dO', dap.step_out, { desc = '[D]ebug: Step [O]ut' })
    vim.keymap.set('n', '<leader>dt', dap.terminate, { desc = '[D]ebug: [T]erminate' })
    vim.keymap.set('n', '<leader>du', dapui.toggle, { desc = '[D]ebug: Toggle [U]I' })
  end,
}
