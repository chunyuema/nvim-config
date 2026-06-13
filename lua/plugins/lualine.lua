return {
	"nvim-lualine/lualine.nvim",
	config = function()
		require("lualine").setup({
			options = {
				theme = "nord",
				globalstatus = true, -- Optional: keeps one statusline at the bottom if you use splits
			},
			sections = {
				lualine_c = {
					{
						"filename",
						path = 1, -- 0: Just filename, 1: Relative path, 2: Absolute path
					},
				},
			},
		})
	end,
}
