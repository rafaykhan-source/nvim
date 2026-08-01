local keymap = vim.keymap.set

keymap('n', '<Esc>', function()
  vim.cmd.nohlsearch()
end)

keymap('n', 'grf', function()
  vim.lsp.buf.format()
end)

keymap('n', '<Leader>e', function()
  MiniFiles.open()
end)

keymap('n', '<Leader>f', function()
  MiniPick.builtin.files()
  -- Snacks.picker.files()
end)
keymap('n', '<Leader>/', function()
  MiniPick.builtin.grep_live()
  -- Snacks.picker.grep()
end)
keymap('n', '<Leader>h', function()
  MiniPick.builtin.help()
end)

keymap('n', '<Leader>g', function()
  Snacks.gitbrowse()
end)
