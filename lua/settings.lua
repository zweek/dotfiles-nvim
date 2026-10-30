-- numbers
vim.o.number = true
vim.o.relativenumber = true

vim.o.cursorline = true

vim.o.scrolloff = 999

-- Tab width: 4
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.signcolumn = "yes"
vim.o.winborder = 'rounded'

-- search settings
vim.o.incsearch = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false

-- split settings
vim.o.splitbelow = true
vim.o.splitright = true

vim.o.virtualedit = "block"
vim.o.inccommand = "split"

vim.o.termguicolors = true

-- netrw
vim.api.nvim_create_autocmd('filetype', {
    pattern = 'netrw',
    callback = function()
        vim.o.number = true
        vim.o.relativenumber = true
    end
})

-- quickly highlight text when yanking
vim.api.nvim_create_autocmd('TextYankPost', {
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function()
        vim.highlight.on_yank()
    end,
})
