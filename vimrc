set path+=.,,**
set ignorecase
set incsearch
set hlsearch
autocmd BufWritePre * :%s/\s\+$//e
set clipboard=unnamed,unnamedplus
nnoremap y "+y
vnoremap y "+y
nnoremap Y "+Y
nnoremap yy "+yy

nnoremap <Tab> :bnext<CR>
nnoremap <S-Tab> :bprev<CR>
nnoremap <Leader>n :bnext<CR>
nnoremap <Leader>p :bprev<CR>

colorscheme evening

set backup
set dir=%TMP%
set backupdir=%TMP%
set directory=%TMP%
set noundofile

" Use Cygwin's bash

" Cygwin lives on D: in your case
let $PATH = 'D:\cygwin\bin;' . $PATH

set shell=D:\cygwin\bin\bash.exe
set shellcmdflag=-c
set shellxquote=\"
set shellquote=
set shellslash
set shellpipe=2>&1\|\ tee
set shellredir=>%s\ 2>&1
