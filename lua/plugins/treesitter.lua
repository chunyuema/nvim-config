return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	lazy = false,
	priority = 1000,
	-- We skip the "configs" setup entirely because that's what is crashing
	config = function()
		-- This command tells Neovim to start using Treesitter for highlighting
		-- whenever you enter a Python file, bypassing the need for configs.setup
		vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
			pattern = "*.py",
			callback = function()
				pcall(vim.treesitter.start)
			end,
		})
	end,
}
