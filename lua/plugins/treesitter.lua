local group = vim.api.nvim_create_augroup('hyber_treesitter', {})

local function parser_lang(buf)
  local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
  if lang and vim.list_contains(require('nvim-treesitter').get_installed('parsers'), lang) then
    return lang
  end
end

---@type LazySpec
return {
  {
    'nvim-treesitter/nvim-treesitter',
    version = false,
    build = ':TSUpdate',
    branch = 'main',
    lazy = false,
    cmd = { 'TSUpdate', 'TSInstall', 'TSLog', 'TSUninstall' },
    opts_extend = { 'ensure_installed' },
    ---@type TSConfig
    ---@diagnostic disable-next-line: missing-fields
    opts = {
      ensure_installed = {
        'comment',
        'diff',
        'git_config',
        'gitcommit',
        'git_rebase',
        'gitignore',
        'gitattributes',
        'printf',
        'bash',
        'fish',
        'just',
        'make',
        'cmake',
        'dot',
        'http',
        'dockerfile',
        'xml',
        'yaml',
        'toml',
        'json',
        'json5',
        'mermaid',
        'lua',
        'luap',
        'luadoc',
        'markdown_inline',
        'query',
        'regex',
        'html',
        'jsdoc',
        'java',
        'javascript',
        'typescript',
        'tsx',
        'styled',
        'vue',
        'svelte',
        'astro',
        'angular',
        'css',
        'scss',
        'vim',
        'vimdoc',
        'rust',
        'ruby',
        'python',
        'c',
        'cpp',
        'go',
        'gosum',
        'gomod',
        'gowork',
        'sql',
        'graphql',
        'nginx',
        'glsl',
      },
    },
    config = function(_, opts)
      local TS = require('nvim-treesitter')
      TS.setup(opts)
      local installed = TS.get_installed('parsers')

      local install = vim.tbl_filter(function(lang)
        return not vim.list_contains(installed, lang)
      end, opts.ensure_installed)
      if #install > 0 then
        TS.install(install, { summary = true }):await(vim.schedule_wrap(function()
          for _, buf in ipairs(vim.api.nvim_list_bufs()) do
            if vim.api.nvim_buf_is_loaded(buf) and vim.list_contains(install, parser_lang(buf)) then
              vim.api.nvim_exec_autocmds('FileType', { group = group, buf = buf })
            end
          end
        end))
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = group,
        callback = function(ev)
          if not parser_lang(ev.buf) then
            return
          end

          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          pcall(vim.treesitter.start, ev.buf)
        end,
      })

      vim.filetype.add({
        pattern = {
          ['.*gitlab%-ci%.ya?ml'] = 'yaml.gitlab',
        },
      })
    end,
  },

  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    event = 'VeryLazy',
    opts = {
      move = {
        set_jumps = true,
        keys = {
          goto_next_start = { [']f'] = '@function.outer', [']a'] = '@parameter.inner' },
          goto_next_end = { [']F'] = '@function.outer', [']A'] = '@parameter.inner' },
          goto_previous_start = { ['[f'] = '@function.outer', ['[a'] = '@parameter.inner' },
          goto_previous_end = { ['[F'] = '@function.outer', ['[A'] = '@parameter.inner' },
        },
      },
      select = {
        keys = {
          ['af'] = '@function.outer',
          ['if'] = '@function.inner',
          ['ac'] = '@class.outer',
          ['ic'] = '@class.inner',
        },
      },
    },
    config = function(_, opts)
      local TS = require('nvim-treesitter-textobjects')
      TS.setup(opts)

      ---@param buf integer
      local attach = function(buf)
        local lang = parser_lang(buf)
        if not lang or not vim.treesitter.query.get(lang, 'textobjects') then
          return
        end
        local moves = vim.tbl_get(opts, 'move', 'keys') ---@type table<string, table<string, string>>
        local selects = vim.tbl_get(opts, 'select', 'keys') ---@type table<string, string>

        for method, keymaps in pairs(moves) do
          for key, query in pairs(keymaps) do
            if not vim.wo.diff then
              vim.keymap.set({ 'n', 'x', 'o' }, key, function()
                require('nvim-treesitter-textobjects.move')[method](query, 'textobjects')
              end, {
                buf = buf,
                silent = true,
              })
            end
          end
        end

        for key, query in pairs(selects) do
          if not vim.wo.diff then
            vim.keymap.set({ 'x', 'o' }, key, function()
              require('nvim-treesitter-textobjects.select').select_textobject(query, 'textobjects')
            end, {
              buf = buf,
              silent = true,
            })
          end
        end
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = group,
        callback = function(ev)
          attach(ev.buf)
        end,
      })
      vim.tbl_map(attach, vim.api.nvim_list_bufs())
    end,
  },

  -- Automatically add closing tags for HTML and JSX
  {
    'windwp/nvim-ts-autotag',
    event = 'InsertEnter',
    opts = {},
  },

  -- rainbow bracket
  {
    'HiPhish/rainbow-delimiters.nvim',
    event = 'BufRead',
    config = function()
      local rainbow_delimiters = require('rainbow-delimiters')
      vim.g.rainbow_delimiters = {
        strategy = {
          [''] = rainbow_delimiters.strategy['global'],
          vim = rainbow_delimiters.strategy['local'],
        },
        query = {
          [''] = 'rainbow-delimiters',
          lua = 'rainbow-blocks',
        },
        highlight = {
          'RainbowDelimiterBlue',
          'RainbowDelimiterYellow',
          'RainbowDelimiterCyan',
          'RainbowDelimiterViolet',
          'RainbowDelimiterRed',
          'RainbowDelimiterOrange',
          'RainbowDelimiterGreen',
        },
      }
    end,
  },
}
