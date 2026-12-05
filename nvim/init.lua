--Lua config for Nvim
----KEYS
local function map(mode, key, remap)
    vim.keymap.set(mode, key, remap, { silent = true })
end

vim.g.mapleader = ","

-- replace with x, helpful for md todo boxes
map("n", "<leader>x", "rx")
map("n", "<leader>a", ":pwd")
map("n", "<leader>f", ":Format<cr>")
map("n", "<leader>e", ":Lexplore<cr>")
map("i", "<C-c>", "<ESC>")
-- edit / source init.lua
map("n", "<leader>rc", ":e ~/.config/nvim/init.lua<cr>")
map("n", "<leader>rr", ":so ~/.config/nvim/init.lua<cr>")
-- turn off search highlighting
map("n", "<space>", ":noh<cr>")
-- make windows even/zoom in on one
map("n", "-", "<c-w>|")
map("n", "=", "<c-w>=")
-- " Select buffers with alt+ alt _
map("n", "<M-]>", ":bn<cr>")
map("n", "<M-[>", ":bp<cr>")
-- "open fugitiv
map("n", "<leader>git", ":Git<cr>")
-- Enter Explorer
map("n", "<leader>pp", ":Ex<cr>")
--- Wiki style linking md files in dir
vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "markdown", "text"},
    callback = function ()
       vim.opt.suffixesadd:append({".md"})
       map("n","<leader>gf", ":e %:h/<cfile>.md<CR>")
    end
})

-- "General Setting
vim.opt.splitright = true
vim.opt.termguicolors = true
vim.opt.backspace = "indent,eol,start"
vim.opt.relativenumber = false 
vim.opt.number = true
vim.opt.ruler = true
vim.opt.showcmd = true
vim.opt.showcmd = true
vim.opt.incsearch = true
vim.opt.linebreak = true
vim.opt.hlsearch = true
vim.opt.hidden = true
vim.opt.wrapmargin = 0
vim.opt.textwidth = 0
vim.opt.compatible = false
vim.opt.wrap = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.swapfile = false
vim.opt.scrolloff = 4
vim.opt.signcolumn = "no"
vim.opt.visualbell = false
vim.opt.breakindent = true
vim.opt.clipboard = "unnamedplus"


-- THIS IS LIKELY OVERWRITTEN BY tpope/vim-slueth
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = -1
vim.opt.smarttab = true
-- " mouse
vim.opt.mouse = "a"

-- tmux navigator settings
-- let g:tmux_navigator_no_mappings = 1
vim.g.tmux_navigator_no_mappings = 1
map("n", "<M-h>", ":TmuxNavigateLeft<cr>")
map("n", "<M-l>", ":TmuxNavigateRight<cr>")
map("n", "<M-j>", ":TmuxNavigateDown<cr>")
map("n", "<M-k>", ":TmuxNavigateUp<cr>")

-- " WSL yank support
vim.cmd([[
let s:clip = '/mnt/c/Windows/System32/clip.exe'
if executable(s:clip)
    augroup WSLYank
        autocmd!
        autocmd TextYankPost * if v:event.operator ==# 'y' | call system(s:clip, @0) | endif
    augroup END
endif
]])

-- "PLUGINS
vim.cmd([[
call plug#begin()
Plug 'neanias/everforest-nvim', {'branch': 'main'}
    Plug 'mhartington/formatter.nvim'
    Plug 'akinsho/bufferline.nvim'
    Plug 'dracula/vim', { 'as': 'dracula' }
    Plug 'arcticicestudio/nord-vim'
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-telescope/telescope.nvim'
    Plug 'tpope/vim-commentary'
    Plug 'tpope/vim-surround'
    Plug 'tpope/vim-fugitive'
    Plug 'christoomey/vim-tmux-navigator'
    Plug 'nvim-lualine/lualine.nvim'
    Plug 'kyazdani42/nvim-web-devicons'
    Plug 'nvim-treesitter/nvim-treesitter',
    Plug 'windwp/nvim-autopairs'
    Plug 'tpope/vim-sleuth'
    Plug 'mason-org/mason.nvim',
    Plug 'saghen/blink.cmp' , {'tag':'v1.*'}
    Plug 'L3MON4D3/LuaSnip'
    Plug 'dNitro/vim-pug-complete', { 'for': ['jade', 'pug'] }
    Plug 'neovim/nvim-lspconfig'
    Plug 'mason-org/mason-lspconfig.nvim'

call plug#end()
]])

require("nvim-autopairs").setup {}


-- removed from above
-- Plug 'junegunn/fzf',{'do':{-> fzf#install()}}
-- "TELESCOPE SETTINGS/BINDS
map("n", "<leader><leader>", "<cmd>Telescope find_files<cr>")
map("n", "<leader>bb", "<cmd>Telescope buffers<cr>")
map("n", "<leader>gg", "<cmd>Telescope live_grep<cr>")

require 'telescope'.setup({
    defaults = {
        find_command = { "rg", "-i", "--hidden", "--files", "-g", "!.git" }
    }
})
function showDiagnostics()
    local opts = {
        focusable = false,
        close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
        border = 'rounded',
        source = 'always',
        prefix = ' ',
    }
    vim.diagnostic.open_float(nil, opts)
end

vim.keymap.set('n', '<leader>d', showDiagnostics)
-- popup window diag
vim.api.nvim_create_autocmd("CursorHold", {
    buffer = bufnr,
    callback = function()
    end
})
---nvim-treesitter
require('nvim-treesitter')
-- start bufferline
require('bufferline').setup({
})
-- start status bar
require('lualine').setup({
    options = {
        theme = 'everforest'
    }
})
----- Formmater
-- local util = require "formatter.util"


-- Mason LSP manager
require("mason").setup()
--autocomplet with blink
require('blink.cmp').setup({
    keymap = { preset = 'default'},
    sources = {default = {'lsp', 'path', 'snippets', 'buffer'}},
})
local capabilities = require('blink.cmp').get_lsp_capabilities()


vim.lsp.config('*', {capabilities = capabilities,})
require("mason-lspconfig").setup({automatic_enable = true})
require('blink.cmp').setup({
  keymap = { preset = 'default' },

  appearance = {
    nerd_font_variant = 'mono'
  },

  completion = {
    documentation = { auto_show = true }
  },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },

  fuzzy = {
    implementation = "prefer_rust_with_warning",
  },
})

vim.cmd('autocmd BufEnter * set formatoptions-=cro')
vim.cmd('autocmd BufEnter * setlocal formatoptions-=cro')
-- Colorscheme
vim.cmd "colorscheme dracula"
-- transparency for niri / alacritty
vim.api.nvim_set_hl(0,"Normal", {bg = "none"})
vim.api.nvim_set_hl(0, "NormalFloat", {bg = "none"})

-- ron comments
vim.api.nvim_create_autocmd("FileType", {
    pattern = "ron",
    callback = function()
        vim.bo.commentstring = "// %s"
    end
})

