return {
        "wojciech-kulik/filenav.nvim",
        pin = true, -- Lock actual plugin version
        event = "VeryLazy",
        opts = {
                -- You can customize the keys, default is <M-i> / <M-o>
                prev_file_key = "<leader>[[", -- Back (previous file)
                next_file_key = "<leader>]]", -- Forward (next file)
                max_history = 100,
        },
        config = function()
                -- Map <Leader>> to go back (<C-o>)
                vim.keymap.set('n', '<leader>[[', '<C-o>', { desc = "Go back in jumplist" })
                -- Map <Leader><< to go forward (<C-i>)
                vim.keymap.set('n', '<leader>]]', '<C-i>', { desc = "Go forward in jumplist" })
        end,
}
