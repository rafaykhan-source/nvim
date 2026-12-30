local utils = require('utils')
local gh = utils.get_github_repository_url

vim.pack.add({
  gh('neovim/nvim-lspconfig'),
})

vim.lsp.enable({
  'lua_ls',
  'stylua',
})

vim.lsp.enable({
  'ruff',
  'ty',
})

vim.lsp.enable({
  'rumdl',
  'marksman',
})

vim.lsp.enable({
  'tinymist',
})

vim.lsp.enable({
  'ts_ls',
  'tailwindcss',
  'eslint',
  'svelte',
})

vim.lsp.enable({
  'bashls',
})

vim.lsp.enable({ 'yamlls' })
