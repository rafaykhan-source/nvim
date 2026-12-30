local keymap = vim.keymap.set

keymap('n', '<Esc>', function()
  vim.cmd.nohlsearch()
end)

keymap('n', 'grf', function()
  vim.lsp.buf.format()
end, {
  desc = 'vim.lsp.buf.format()',
})

keymap('n', '<Leader>e', function()
  MiniFiles.open()
end, {
  desc = '[E]xplorer',
})

keymap('n', '<Leader>f', function()
  MiniPick.builtin.files()
end, {
  desc = '[F]ile Picker',
})

keymap('n', '<Leader>/', function()
  MiniPick.builtin.grep_live()
end, {
  desc = 'Grep Search',
})

keymap('n', '<Leader>h', function()
  MiniPick.builtin.help()
end, {
  desc = '[H]elp',
})

keymap('n', '<Leader>g', function()
  Snacks.gitbrowse()
end, {
  desc = '[G]it Browse',
})

local clean = function()
  local inactive = vim
    .iter(vim.pack.get())
    :filter(function(x)
      return not x.active
    end)
    :map(function(x)
      return x.spec.name
    end)
    :totable()
  vim.pack.del(inactive)
end

keymap('n', '<Leader>c', clean, {
  desc = '[C]lean',
})
