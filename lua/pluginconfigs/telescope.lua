require("telescope").setup({
    defaults = {
        preview = {
            treesitter = false,
        },
        layout_config = {
            horizontal = {
                width = 0.8,
                height = 0.9,
            }
        },
    },
})

vim.keymap.set('n', '<leader>fs', ':Telescope find_files<CR>')
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep theme=ivy<CR>')
vim.keymap.set('n', '<leader>m', ':Telescope marks<CR>')
