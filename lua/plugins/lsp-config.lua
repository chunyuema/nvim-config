-- 1. Helper function to find the right python path
-- It checks for an active venv or Conda env, then falls back to system python
local function get_python_path()
	-- Check for an active virtualenv or a Miniconda environment
	local venv = os.getenv("VIRTUAL_ENV") or os.getenv("CONDA_PREFIX")
	if venv then
		return venv .. "/bin/python"
	end
	-- Fallback to system python in PATH
	return vim.fn.exepath("python3") or vim.fn.exepath("python") or "python"
end

return {
	-- Mason: installs LSP servers
	{
		"mason-org/mason.nvim",
		build = ":MasonUpdate",
		config = true,
	},

	-- LSP configurations and Bridge
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			-- Setup Mason-LSPConfig first
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls", "pyright", "ts_ls", "clangd", "html" },
			})

			-- Define Capabilities (for autocompletion)
			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

			-- Define Shared on_attach (for keybindings)
			local on_attach = function(_, bufnr)
				local map = function(mode, lhs, rhs, desc)
					vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
				end

				map("n", "gd", vim.lsp.buf.definition, "Goto Definition")
				map("n", "gr", vim.lsp.buf.references, "References")
				map("n", "K", vim.lsp.buf.hover, "Hover")
				map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
				map("n", "<leader>ca", vim.lsp.buf.code_action, "Code Action")
			end

			---
			-- LSP Server Configurations
			---

			-- Lua
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
				on_attach = on_attach,
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
					},
				},
			})

			-- Python (Pyright) with Dynamic Venv Detection
			vim.lsp.config("pyright", {
				capabilities = capabilities,
				on_attach = on_attach,
				settings = {
					python = {
						pythonPath = get_python_path(),
						analysis = {
							typeCheckingMode = "basic",
							autoSearchPaths = true,
							useLibraryCodeForTypes = true,
							-- ADD THIS SECTION BELOW
							diagnosticSeverityOverrides = {
								-- Fixes the "Literal[False]" error in models
								reportArgumentType = "none",
								-- Fixes "objects" is unknown (Django's dynamic manager)
								reportAttributeAccessIssue = "none",
								-- Fixes general type issues that often plague Django stubs
								reportGeneralTypeIssues = "none",
							},
						},
					},
				},
			})

			-- TypeScript/JavaScript
			vim.lsp.config("ts_ls", {
				capabilities = capabilities,
				on_attach = on_attach,
			})

			-- C/C++ (Clangd)
			vim.lsp.config("clangd", {
				capabilities = capabilities,
				on_attach = on_attach,
				cmd = {
					"clangd",
					"--background-index",
					"--query-driver=/usr/bin/clang++,/usr/bin/clang,/opt/homebrew/bin/mpicc",
				},
				init_options = {
					fallbackFlags = {
						"-D_GNU_SOURCE",
						"-I/opt/homebrew/Cellar/open-mpi/5.0.8/include",
						"-I/opt/homebrew/opt/libomp/include",
						"-fopenmp",
					},
				},
				root_uri = function(bufnr)
					return vim.fs.root(bufnr, { "compile_commands.json", ".git" })
				end,
			})

			-- Finalize: Enable the servers
			vim.lsp.enable({ "lua_ls", "pyright", "ts_ls", "clangd" })
		end,
	},
}
