set nocompatible
set encoding=utf-8

if has('win32') || has ('win64')
    let g:my_vim_directory = $HOME."/vimfiles"
else
    let g:my_vim_directory = $HOME."/.vim"
endif

let g:has_autocomplete = has("patch-9.1.1590")

runtime vimrcs/start.vim
runtime vimrcs/session.vim
runtime vimrcs/plugins.vim

filetype plugin indent on
syntax on
let mapleader = ","

if has("vim9script")
    if !g:has_autocomplete
        runtime vimrcs/vimcomplete.vim
    endif
    runtime vimrcs/language_servers.vim
endif
runtime vimrcs/airline.vim
runtime vimrcs/fzf.vim
runtime vimrcs/misc_helpers.vim
runtime vimrcs/nerdtree.vim
runtime vimrcs/asyncrun.vim
runtime vimrcs/markdownpreview.vim
runtime vimrcs/fugitive.vim
runtime vimrcs/largefiles.vim
runtime vimrcs/pencil.vim

" Search case sensitivity
set smartcase
" Highlight search items
set hlsearch
" Better completion in command mode
"set wildmenu
set wildmode=longest:full
if has("patch-9.1.463")
    set wildoptions+=fuzzy
endif
" Line numbers
set nu
" Use 4 spaces rather than tabs
set ts=4
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
set smarttab

" Completion
set complete=o,.,w,b,u,k
set completeopt=menu,preview,menuone,noselect,popup
if has("patch-9.1.463")
    set completeopt+=fuzzy
endif
if has("patch-9.1.1267")
    set completefuzzycollect+=keyword,files
endif
if g:has_autocomplete
    set autocomplete
    set autocompletedelay=250
endif

" Enable histogram diff
if has('nvim-0.3.2') || has("patch-8.1.0360")
    set diffopt=filler,internal,algorithm:histogram,indent-heuristic
endif

" Swapfiles
if !has("nvim")
    if !isdirectory(expand("~/.vimswap"))
        call mkdir(expand("~/.vimswap"), "p")
    endif
    set directory^=~/.vimswap//
endif

" Session
set ssop-=options,folds

set mouse=
set cino+=(0,L0

let c_space_errors=1

"use jj to escape insert mode
inoremap jj <Esc>

" Code folding with space bar
nnoremap <space> za

"Buffer KeyBind \l
nnoremap <leader>l :ls<CR>:b<space>

" History registers
nnoremap <leader>rh :reg 0 1 2 3 4 5 6 7 8 9<CR>

" Paste in visual mode without yanking with P
xnoremap <expr> P '"_d"'.v:register.'P'

if has('nvim')
    tnoremap <C-w>N <C-\><C-n>
    tnoremap <C-w>h <C-\><C-n><C-w>h
    tnoremap <C-w>j <C-\><C-n><C-w>j
    tnoremap <C-w>k <C-\><C-n><C-w>k
    tnoremap <C-w>l <C-\><C-n><C-w>l
endif

runtime vimrcs/colorscheme.vim

