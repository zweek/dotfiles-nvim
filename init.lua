require("remap")
require("settings")

vim.pack.add({
    { src = "https://github.com/jiangmiao/auto-pairs" },
    { src = "https://github.com/catgoose/nvim-colorizer.lua" },

    { src = "https://github.com/mason-org/mason.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/catppuccin/nvim" },
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    { src = "https://github.com/abecodes/tabout.nvim" },
    { src = "https://github.com/L3MON4D3/LuaSnip" },
    { src = "https://github.com/folke/flash.nvim" },
    { src = "https://github.com/mluders/comfy-line-numbers.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    -- { src = "https://github.com/" },
})

require("mason").setup()
require("pluginconfigs.lspconfig")
require("pluginconfigs.catppuccin")
require("pluginconfigs.lualine")
require("pluginconfigs.tabout")
require("pluginconfigs.luasnip")
require("pluginconfigs.flash")
require("pluginconfigs.comfy-line-numbers")
require("pluginconfigs.telescope")

vim.lsp.enable({ 'lua_ls', 'ts_ls', 'csharp_ls' })

