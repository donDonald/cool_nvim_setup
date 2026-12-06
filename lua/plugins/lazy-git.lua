return {
        "kdheepak/lazygit.nvim",
        pin = true, -- Lock actual plugin version
        lazy = true,
        cmd = {
                "LazyGit",
                "LazyGitConfig",
                "LazyGitCurrentFile",
                "LazyGitFilter",
                "LazyGitFilterCurrentFile",
        },
        -- Optional: For floating window border decoration
        dependencies = {
                "nvim-lua/plenary.nvim",
        },
        keys = {
                { "<leader>ll", "<cmd>LazyGit<cr>", desc = "Open up Lazygit" },
                { "<leader>lh", "<cmd>LazyGitLog<cr>", desc = "Show git history" },
                { "<leader>lf", "<cmd>LazyGitFilter<cr>", desc = "Show Lazygit Filter tool" },
        },
        -- Update neo-tree git status upon lazy-git closure
        config = function()
                vim.api.nvim_create_autocmd("TermClose", {
                pattern = "*lazygit*",
                callback = function()
                        require("neo-tree.events").fire_event("git_event")
                end,
                })
        end
}
