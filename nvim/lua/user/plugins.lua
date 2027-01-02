local fn = vim.fn

local lazypath = fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  "neovim/nvim-lspconfig",
  "folke/tokyonight.nvim",
  "folke/trouble.nvim",
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate"
  },
  "nvim-tree/nvim-tree.lua",
  "lewis6991/gitsigns.nvim",
  "nvim-lualine/lualine.nvim",
  {'akinsho/bufferline.nvim', dependencies = 'nvim-tree/nvim-web-devicons'},
  "nvim-tree/nvim-web-devicons",
  "moll/vim-bbye",
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
  "hrsh7th/cmp-cmdline",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-nvim-lua",
  "ray-x/lsp_signature.nvim",
  "tpope/vim-fugitive",
  "mhartington/formatter.nvim",
  "nvim-telescope/telescope.nvim",
  { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  {
    'mrcjkb/rustaceanvim',
    lazy = false,
  },
  "rust-lang/rust.vim",
  "mason-org/mason.nvim",
  "mason-org/mason-lspconfig.nvim",
  "L3MON4D3/LuaSnip",
  "saadparwaiz1/cmp_luasnip",
  "kylechui/nvim-surround",
  "milisims/nvim-luaref",
  "rhysd/git-messenger.vim",
  "sindrets/diffview.nvim",
  "NoahTheDuke/vim-just",
  "jinh0/eyeliner.nvim",
  "stevearc/conform.nvim",
  "mfussenegger/nvim-lint",
})
