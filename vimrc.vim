" Core
set nocompatible
syntax on
filetype plugin indent on
set backspace=indent,eol,start

" Leader Key
let mapleader = " "

" Interface
set number
set relativenumber
set wrap
set mouse=a
set showcmd
set laststatus=2
set scrolloff=8
set termguicolors

" Colorscheme
colorscheme default
set background=dark

if exists('$TMUX')
    set t_Co=256
endif

" Indentation
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent

" Search
set incsearch
set hlsearch
set ignorecase
set smartcase

" Editing
set clipboard=unnamedplus
set undofile
set undodir=~/.vim/undodir
set noswapfile
set nobackup

" Window Splitting
set splitright
set splitbelow

" General Keybindings
inoremap jk <Esc>
nnoremap <leader>w :w!<CR>
nnoremap <leader>q :q!<CR>
nnoremap <leader>/ :nohlsearch<CR>

" Navigation
nnoremap j gj
nnoremap k gk
nnoremap H ^
nnoremap L $

" Window Navigation
nnoremap <leader>h <C-w>h
nnoremap <leader>j <C-w>j
nnoremap <leader>k <C-w>k
nnoremap <leader>l <C-w>l

" File Explorer
nnoremap <leader>e :Explore<CR>
nnoremap <leader>E :Lexplore<CR>

" Clipboard
vnoremap <leader>y :w !wl-copy<CR><CR>
