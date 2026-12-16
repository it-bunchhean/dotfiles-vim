" Basic settings
set nocompatible
set encoding=utf-8
set fileencoding=utf-8
set mouse=a

set number
set relativenumber
set showmatch
set wildmenu
set hidden

" Indentation
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set autoindent
set smartindent

" Search
set hlsearch
set incsearch
set ignorecase
set smartcase

" Display
syntax enable
filetype plugin indent on

set background=dark
set laststatus=1
set ruler
set signcolumn=no

if has('termguicolors')
    set termguicolors
endif

" Backup and undo
set nobackup
set nowritebackup
set noswapfile

set undofile
set undodir=~/.vim/undodir

" Clipboard
if has('clipboard')
    set clipboard=unnamedplus
endif

" Leader key
let mapleader = " "

" Key mappings
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>x :wq<CR>
inoremap jk <Esc>
nnoremap <Esc> :nohlsearch<CR>

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Plugins
call plug#begin('~/.vim/plugged')

Plug 'preservim/nerdtree'

Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'

" Plug 'vim-airline/vim-airline'
" Plug 'vim-airline/vim-airline-themes'

Plug 'morhetz/gruvbox'

Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'

call plug#end()

" Plugin configuration
nnoremap <leader>n :NERDTreeToggle<CR>

nnoremap <leader>f :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>g :GFiles<CR>

nnoremap <leader>gs :Git<CR>

" Colorscheme
" colorscheme gruvbox

" Airline
let g:airline#extensions#tabline#enabled = 1
let g:airline_powerline_fonts = 1
let g:airline_theme = 'dark'
