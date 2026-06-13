return {
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
            "nvim-telescope/telescope-ui-select.nvim",
        },
        config = function()
            local telescope = require("telescope")
            local builtin = require("telescope.builtin")

            telescope.setup({
                defaults = {
                    layout_strategy = "horizontal",
                    layout_config = {
                        horizontal = {
                            preview_width = 0.7,
                        },
                    },
                    -- These are the standard, reliable scroll keys
                    mappings = {
                        i = {
                            ["<C-d>"] = "preview_scrolling_down",
                            ["<C-u>"] = "preview_scrolling_up",
                        },
                        n = {
                            ["<C-d>"] = "preview_scrolling_down",
                            ["<C-u>"] = "preview_scrolling_up",
                        },
                    },
                },
            })

            telescope.load_extension("fzf")
            telescope.load_extension("ui-select")

            -- THE FIX: 
            -- Instead of a custom previewer, we just tell Git to use Delta
            -- as the pager specifically for this command.
            vim.keymap.set("n", "<leader>fd", function()
                builtin.git_status({
                    git_command = { 
                        "git", 
                        "-c", "core.pager=delta", 
                        "-c", "delta.paging=never", 
                        "-c", "delta.side-by-side=false", 
                        "status", "--short" 
                    },
                    -- This ensures Telescope uses its internal terminal to render the pager
                    use_terminal = true,
                    initial_mode = "normal",
                })
            end, { desc = "Git Status (Delta)" })

            -- Other standard maps
            vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
        end,
    },
}