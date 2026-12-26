---@type LazySpec
return {
  {
    'neovim/nvim-lspconfig',
    event = 'BufReadPre',
    dependencies = {
      'b0o/schemastore.nvim',
      'mason-org/mason.nvim',
    },
    opts = function()
      local icons = require('config.icons')

      return {
        ---@type lsp.ClientCapabilities
        capabilities = {
          workspace = {
            fileOperations = {
              didRename = true,
              willRename = true,
            },
          },
        },
        ---@type vim.diagnostic.Opts
        diagnostics = {
          underline = true,
          update_in_insert = false,
          virtual_text = {
            spacing = 4,
            source = 'if_many',
          },
          severity_sort = true,
          signs = {
            text = {
              [vim.diagnostic.severity.ERROR] = icons.diagnostics.Error,
              [vim.diagnostic.severity.WARN] = icons.diagnostics.Warn,
              [vim.diagnostic.severity.INFO] = icons.diagnostics.Info,
              [vim.diagnostic.severity.HINT] = icons.diagnostics.Hint,
            },
          },
        },
      }
    end,
    config = function(_, opts)
      opts.diagnostics.virtual_text.prefix = function(diagnostic)
        return opts.diagnostics.signs.text[diagnostic.severity]
      end
      vim.diagnostic.config(vim.deepcopy(opts.diagnostics))

      vim.lsp.config('*', { capabilities = opts.capabilities })

      local registry = require('mason-registry')
      local function enable_servers(packages)
        local servers = {}
        for _, pkg in ipairs(packages) do
          local server = vim.tbl_get(pkg.spec, 'neovim', 'lspconfig')
          if server and server ~= 'ts_ls' then
            table.insert(servers, server)
          end
        end
        if #servers > 0 then
          vim.lsp.enable(servers)
        end
      end

      enable_servers(registry.get_installed_packages())
      registry:on(
        'package:install:success',
        vim.schedule_wrap(function(pkg)
          enable_servers({ pkg })
        end)
      )
    end,
  },

  {
    'mason-org/mason.nvim',
    cmd = 'Mason',
    build = ':MasonUpdate',
    opts = {
      ensure_installed = {
        'lua-language-server',
        'bash-language-server',
        'gopls',
        'golangci-lint-langserver',
        'rust-analyzer',
        'ty',
        'ruff',
        'solargraph',
        'yaml-language-server',
        'gitlab-ci-ls',
        'docker-compose-language-service',
        'dockerfile-language-server',
        'tombi',
        'sqls',
        'json-lsp',
        'vtsls',
        'tsc',
        'angular-language-server',
        'vue-language-server',
        'tailwindcss-language-server',
        'css-variables-language-server',
        'emmet-language-server',
        'stylelint-language-server',
        'eslint-lsp',
        'html-lsp',
        'css-lsp',
        'glsl_analyzer',
        'fish-lsp',
        'just-lsp',
      },
    },
    ---@param opts MasonSettings | {ensure_installed: string[]}
    config = function(_, opts)
      require('mason').setup(opts)
      local mr = require('mason-registry')
      local function ensure_installed()
        for _, tool in ipairs(opts.ensure_installed) do
          local p = mr.get_package(tool)
          if not p:is_installed() then
            p:install()
          end
        end
      end
      if mr.refresh then
        mr.refresh(ensure_installed)
      else
        ensure_installed()
      end
    end,
  },

  {
    'nvimdev/lspsaga.nvim',
    event = 'LspAttach',
    keys = {
      { '<C-w>d', '<Cmd>Lspsaga show_line_diagnostics<CR>', desc = 'Show current line diagnostic' },
      { ']d', '<Cmd>Lspsaga diagnostic_jump_next<CR>', desc = 'Show current line diagnostic' },
      { '[d', '<Cmd>Lspsaga diagnostic_jump_prev<CR>', desc = 'Show current line diagnostic' },
      {
        '[e',
        function()
          require('lspsaga.diagnostic'):goto_prev({ severity = vim.diagnostic.severity.ERROR })
        end,
        desc = 'Prev error diagnostic at current buffer',
      },
      {
        ']e',
        function()
          require('lspsaga.diagnostic'):goto_next({ severity = vim.diagnostic.severity.ERROR })
        end,
        desc = 'Next error diagnostic at current buffer',
      },
      { '<leader>o', '<Cmd>Lspsaga outline<CR>', desc = 'Show outline of current buffer' },
      { 'gd', '<Cmd>Lspsaga goto_definition<CR>', desc = 'Goto cursorword definition' },
      { 'grt', '<Cmd>Lspsaga goto_type_definition<CR>', desc = 'Goto cursorword type definition' },
      { 'K', '<Cmd>Lspsaga hover_doc<CR>', desc = 'Show cursorword doc' },
      { 'grr', '<Cmd>Lspsaga finder<CR>', desc = 'Show cursorword finder' },
      { 'gP', '<Cmd>Lspsaga peek_type_definition<CR>', desc = 'Peek cursorword type definition' },
      { 'gp', '<Cmd>Lspsaga peek_definition<CR>', desc = 'Peek cursorword definition' },
      { 'gra', '<Cmd>Lspsaga code_action<CR>', desc = 'Show code action' },
      { 'grn', '<Cmd>Lspsaga rename<CR>', desc = 'Rename cursorword' },
    },
    opts = {
      outline = {
        layout = 'float',
      },
      rename = {
        in_select = false,
      },
    },
  },
}
