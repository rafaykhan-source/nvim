require("vim._core.ui2").enable()

require("options")
require("autocmds")
require("keymaps")

local gh = function(s)
	return "https://github.com/" .. s
end

vim.pack.add({
	gh("neovim/nvim-lspconfig"),
	gh("folke/tokyonight.nvim"),
	gh("windwp/nvim-autopairs"),
	gh("lewis6991/gitsigns.nvim"),
	gh("nvim-mini/mini.icons"),
	gh("nvim-mini/mini.statusline"),
	gh("nvim-mini/mini.files"),
	gh("folke/snacks.nvim"),
	gh("MeanderingProgrammer/render-markdown.nvim"),
	gh("chomosuke/typst-preview.nvim"),
	gh("folke/which-key.nvim")
})

vim.cmd.packadd("nvim.undotree")
require("lsp")

vim.cmd.colorscheme("tokyonight")
require("nvim-autopairs").setup()
require("mini.icons").setup()
require("mini.statusline").setup()
require("mini.files").setup({
	windows = {
		preview = true,
		width_preview = 64,
	},
})

require("snacks").setup({
    picker = { enabled = true}
})


require("render-markdown").setup({
	html = { enabled = false },
	latex = { enabled = false },
	yaml = { enabled = false },
})
require("typst-preview").setup({})
