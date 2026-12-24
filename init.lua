require('vim._core.ui2').enable()

require('options')
require('keymaps')

local gh = function(s)
  return 'https://github.com/' .. s
end

vim.pack.add({
  gh('neovim/nvim-lspconfig'),
  gh('folke/tokyonight.nvim'),
  gh('windwp/nvim-autopairs'),
  gh('lewis6991/gitsigns.nvim'),
  gh('nvim-mini/mini.icons'),
  gh('nvim-mini/mini.statusline'),
  gh('nvim-mini/mini.files'),
  gh('nvim-mini/mini.pick'),
  gh('folke/snacks.nvim'),
  gh('MeanderingProgrammer/render-markdown.nvim'),
  gh('chomosuke/typst-preview.nvim'),
  gh('folke/which-key.nvim'),
  gh('tpope/vim-fugitive'),
  -- gh('saghen/blink.lib'),
  -- gh('saghen/blink.cmp'),
})

vim.cmd.packadd('nvim.undotree')
require('lsp')

vim.cmd.colorscheme('tokyonight')
require('nvim-autopairs').setup()

require('mini.icons').setup()
require('mini.statusline').setup()
require('mini.pick').setup()
require('mini.files').setup({
  windows = {
    preview = true,
    width_preview = 64,
  },
})

-- local cmp = require('blink.cmp')
-- cmp.build():pwait()
-- cmp.setup({
--   completion = {
--     list = {
--       selection = {
--         preselect = true,
--         auto_insert = false,
--       },
--     },
--   },
--   keymap = {
--     preset = 'default',
--     ['<CR>'] = { 'accept', 'fallback' },
--   },
-- })

require('snacks').setup({})
require('render-markdown').setup({
  html = { enabled = false },
  latex = { enabled = false },
  yaml = { enabled = false },
})

require('typst-preview').setup({})
