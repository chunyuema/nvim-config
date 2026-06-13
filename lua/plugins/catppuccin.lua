return {
	"catppuccin/nvim",
	lazy = false,
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "frappe", -- Your preferred flavour
			transparent_background = false,
			term_colors = true,
			integrations = {
				treesitter = true,
				native_lsp = {
					enabled = true,
					virtual_text = {
						errors = { "italic" },
						hints = { "italic" },
						warnings = { "italic" },
						information = { "italic" },
					},
					underlines = {
						errors = { "undercurl" },
						hints = { "undercurl" },
						warnings = { "undercurl" },
						information = { "undercurl" },
					},
					-- This is the key for Python: it colors "models.Model" differently
					semantic_tokens = true,
				},
				-- Other common integrations
				lsp_trouble = true,
				cmp = true,
				mason = true,
				indent_blankline = { enabled = true },
			},
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}
