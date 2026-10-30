vim.keymap.set("n", "<C-f>", function() require("flash").jump() end)
vim.keymap.set("n", "<C-t>", function() require("flash").treesitter_search() end)
