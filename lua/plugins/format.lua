return {
	{
		"stevearc/conform.nvim",
		event = "BufWritePre",
		config = function()
			require("conform").setup({
				-- Map filetypes to formatters
				formatters_by_ft = {
					lua = { "stylua" },
					javascript = { "prettier" },
					typescript = { "prettier" },
					json = { "prettier" },
					-- Python now handles both imports and code style
					python = { "isort", "black" },
					-- Add this for your Django HTML templates if you use them
					html = { "prettier" },
					sh = { "shfmt" },
					c = { "clang-format" },
					cpp = { "clang-format" },
				},
				formatters = {
					["clang-format"] = {
						-- This adds a "fallback-style" argument
						prepend_args = { "--style={BasedOnStyle: Google, IndentWidth: 4, TabWidth: 4, UseTab: Never}" },
					},
					prettier = {
						prepend_args = { "--tab-width", "4" },
					},
				},

				-- Format on save
				format_on_save = {
					timeout_ms = 1000,
					lsp_fallback = true, -- only if no formatter exists
				},
			})
		end,
	},
}
