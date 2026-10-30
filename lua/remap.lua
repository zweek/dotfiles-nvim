vim.g.mapleader = " "

vim.keymap.set('n', '<leader>fe', vim.cmd.Ex) -- netrw
vim.keymap.set('n', '<leader>FE', ":tabnew<cr>:Ex<cr>") -- open netrw in new tab
vim.keymap.set('n', 'ZX', 'ZZ') -- quicker :wq

vim.keymap.set({'n', 'v'}, 'H', '_')
vim.keymap.set({'n', 'v'}, 'L', '$')
vim.keymap.set({'n', 'v'}, 'gH', 'g0')
vim.keymap.set({'n', 'v'}, 'gL', 'g$')

-- tab navigation
vim.keymap.set('n', '<leader>1', '1gt')
vim.keymap.set('n', '<leader>2', '2gt')
vim.keymap.set('n', '<leader>3', '3gt')
vim.keymap.set('n', '<leader>4', '4gt')
vim.keymap.set('n', '<leader>5', '5gt')
vim.keymap.set('n', '<leader>6', '6gt')
vim.keymap.set('n', '<leader>7', '7gt')
vim.keymap.set('n', '<leader>8', '8gt')
vim.keymap.set('n', '<leader>9', '9gt')
vim.keymap.set('n', '<leader>0', '10gt')
vim.keymap.set('n', '<A-h>', 'gT')
vim.keymap.set('n', '<A-l>', 'gt')

vim.keymap.set('n', '<A-j>', vim.cmd.cnext)
vim.keymap.set('n', '<A-k>', vim.cmd.cprev)

vim.keymap.set('n', '<C-w>C', vim.cmd.tabonly)
vim.keymap.set('n', '<C-w>t', vim.cmd.tabnew)
vim.keymap.set('n', '<C-w><C-t>', vim.cmd.tabnew)

-- move current split window to new tab
vim.keymap.set('n', '<C-w>e', ':tabedit <C-r>%<cr>gT<C-w>cgt')
vim.keymap.set('n', '<C-w><C-e>', ':tabedit <C-r>%<cr>gT<C-w>cgt')

-- move lines of text around
vim.keymap.set('v', '<C-j>', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', '<C-k>', ":m '<-2<CR>gv=gv")

vim.keymap.set('n', '<C-j>', "V:m '>+1<CR>gv=gv<Esc>")
vim.keymap.set('n', '<C-k>', "V:m '<-2<CR>gv=gv<Esc>")

vim.keymap.set('v', 'P', '\"_dP')
-- yank & paste into & from system clipboard
vim.keymap.set({'v', 'n'}, '<leader>y', '\"+y')
vim.keymap.set({'v', 'n'}, '<leader>p', '\"+p')

vim.keymap.set('n', 'U', '<C-r>') -- redo
vim.keymap.set('i', '<C-l>', '<Del>')

vim.keymap.set({'i', 'n'}, '<C-s>', '<Esc>:update<CR>') -- save
vim.keymap.set({'i', 'n'}, '<A-s>', '<Esc>:save ') -- save as

-- wrapping selections in brackets & quotes
vim.keymap.set('v', '<leader>[', 'c[]<Esc>P')
vim.keymap.set('v', '<leader>{', 'c{}<Esc>P')
vim.keymap.set('v', '<leader>(', 'c()<Esc>P')
vim.keymap.set('v', '<leader>b', 'c()<Esc>P')
vim.keymap.set('v', '<leader>\'', 'c\'\'<Esc>P')
vim.keymap.set('v', '<leader>\"', 'c\"\"<Esc>P')
vim.keymap.set('v', '<leader>`', 'c``<Esc>P')
vim.keymap.set('v', '<leader> ', 'c  <Esc>P')

-- wrap lines in brackets (only use in visual line mode)
vim.keymap.set('v', '<leader>}', 's{<CR>}<Esc>Pvi{>k')
vim.keymap.set('v', '<leader>]', 's[<CR>]<Esc>Pvi{>k')
vim.keymap.set('v', '<leader>)', 's(<CR>)<Esc>Pvi{>k')
vim.keymap.set('v', '<leader>B', 's(<CR>)<Esc>Pvi{>k')

-- for normal mode, wrap the word under the cursor
vim.keymap.set('n', '<leader>[', 'ciw[]<Esc>P')
vim.keymap.set('n', '<leader>{', 'ciw{}<Esc>P')
vim.keymap.set('n', '<leader>(', 'ciw()<Esc>P')
vim.keymap.set('n', '<leader>b', 'ciw()<Esc>P')
vim.keymap.set('n', '<leader>\'', 'ciw\'\'<esc>p')
vim.keymap.set('n', '<leader>\"', 'ciw\"\"<Esc>P')
vim.keymap.set('n', '<leader>`', 'ciw``<Esc>P')
vim.keymap.set('n', '<leader> ', 'ciw  <Esc>P')

-- remove brackets around cursor
vim.keymap.set('n', '<leader>d(', 'di(vhp')
vim.keymap.set('n', '<leader>d[', 'di[vhp')
vim.keymap.set('n', '<leader>d{', 'di{vhp')
vim.keymap.set('n', '<leader>dt', 'ditvatp')

-- substitute across file
vim.keymap.set('n', '<leader>s', ':%s//g<Left><Left>')
vim.keymap.set('n', '<leader>#', 'yiw:%s/\\<<C-r>"\\>//g<Left><Left>')
vim.keymap.set('v', '<leader>s', 'y:%s/<C-r>"//g<Left><Left>')

-- delete, yank entire file
vim.keymap.set('n', '<leader>da', 'ggdG')
vim.keymap.set('n', '<leader>ya', 'ggVGy')

-- keep selection when indenting/dedenting
vim.keymap.set('v', '>', '>gv')
vim.keymap.set('v', '<', '<gv')

-- netrw
vim.api.nvim_create_autocmd('filetype', {
    pattern = 'netrw',
    callback = function()
        vim.keymap.set('n', 'h', '-', {remap = true, buffer = true})
        vim.keymap.set('n', 'l', '<cr>', {remap = true, buffer = true})
        vim.keymap.set('n', 'L', 'tgT', {remap = true, buffer = true})
        vim.keymap.set('n', 's', '/', {remap = true, buffer = true})
    end
})

-- markdown specific binds
vim.api.nvim_create_autocmd('bufenter', {
    pattern = {"*.md"},
    callback = function()
        vim.keymap.set('n', 'j', 'gj', {buffer = true})
        vim.keymap.set('n', 'k', 'gk', {buffer = true})
        vim.keymap.set('n', 'gj', 'j', {buffer = true})
        vim.keymap.set('n', 'gk', 'k', {buffer = true})
        -- funni german characters
        -- vim.keymap.set('i', 'aE', 'ä', {buffer = true})
        -- vim.keymap.set('i', 'oE', 'ö', {buffer = true})
        -- vim.keymap.set('i', 'uE', 'ü', {buffer = true})
        -- vim.keymap.set('i', 'AE', 'Ä', {buffer = true})
        -- vim.keymap.set('i', 'OE', 'Ö', {buffer = true})
        -- vim.keymap.set('i', 'UE', 'Ü', {buffer = true})
        -- vim.keymap.set('i', 'sZ', 'ß', {buffer = true})
        -- italics & bold
        vim.keymap.set('v', '<leader>b', 'c****<Esc>hP')
        vim.keymap.set('v', '<leader>i', 'c**<Esc>P')
        vim.keymap.set('n', '<leader>b', 'ciw****<Esc>hP')
        vim.keymap.set('n', '<leader>i', 'ciw**<Esc>P')
    end
})

-- toggle settings
vim.keymap.set('n', '<leader>tw', ':set invwrap<CR>')
vim.keymap.set('n', '<leader>tr', ':set invrelativenumber<CR>')
