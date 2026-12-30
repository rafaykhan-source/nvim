local utils = require('utils')
local gh = utils.get_github_repository_url

vim.pack.add({
  gh('folke/tokyonight.nvim'),
})

local get_colorscheme = function()
  local OVERRIDE = 'tokyonight'
  local colorscheme = 'catppuccin'

  local installed = vim.pack.get()
  local enabled = vim
    .iter(installed)
    :filter(function(x)
      return x.active
    end)
    :totable()

  local themes = vim
    .iter(enabled)
    :map(function(x)
      return x.spec.name
    end)
    :filter(function(x)
      return x:find(OVERRIDE)
    end)
    :totable()

  colorscheme = next(themes) and OVERRIDE or colorscheme

  return colorscheme
end

local colorscheme = get_colorscheme()

vim.cmd.colorscheme(colorscheme)
