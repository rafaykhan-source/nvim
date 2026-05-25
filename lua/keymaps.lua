local keymap = vim.keymap.set

keymap("n", "<Esc>", function()
	vim.cmd.nohlsearch()
end)

keymap("n", "grf", function()
	vim.lsp.buf.format()
end)

keymap("n", "<Leader>e", function()
	MiniFiles.open()
end)

keymap("n", "<Leader>f", function()
	Snacks.picker.files()
end)
keymap("n", "<Leader>/", function()
	Snacks.picker.grep()
end)
keymap("n", "<Leader>h", function()
	Snacks.picker.help()
end)

keymap("n", "<Leader>g", function()
	Snacks.gitbrowse()
end)
