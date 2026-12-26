---@type vim.lsp.Config
return {
  settings = {
    ['rust-analyzer'] = {
      check = {
        allTargets = false,
        command = 'clippy',
        extraArgs = { '--no-deps' },
      },
      imports = {
        granularity = {
          group = 'module',
        },
        prefix = 'self',
      },
      cargo = {
        buildScripts = {
          enable = true,
        },
        features = 'all',
      },
      procMacro = {
        enable = true,
      },
    },
  },
}
