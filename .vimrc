set number
set scrolloff=3

nnoremap <silent> <A-Up> :m-2<cr>
nnoremap <silent> <A-Down> :m+<cr>

tnoremap <Esc> <C-\><C-n>

tnoremap <A-h> <C-\><C-N><C-w>h
tnoremap <A-j> <C-\><C-N><C-w>j
tnoremap <A-k> <C-\><C-N><C-w>k
tnoremap <A-l> <C-\><C-N><C-w>l
inoremap <A-h> <C-\><C-N><C-w>h
inoremap <A-j> <C-\><C-N><C-w>j
inoremap <A-k> <C-\><C-N><C-w>k
inoremap <A-l> <C-\><C-N><C-w>l
nnoremap <A-h> <C-w>h
nnoremap <A-j> <C-w>j
nnoremap <A-k> <C-w>k
nnoremap <A-l> <C-w>l

nnoremap <silent> j gj
nnoremap <silent> k gk
xnoremap <expr> j mode() ==# 'V' ? 'j' : 'gj'
xnoremap <expr> k mode() ==# 'V' ? 'k' : 'gk'

cnoremap w!! execute 'silent! write !sudo tee % >/dev/null' <bar> edit!

nnoremap <F4> :noh<CR>

set showtabline=2

set tabstop=4
set shiftwidth=4
set expandtab

set mouse=

highlight RedundantWhitespace ctermbg=DarkRed guibg=DarkRed
" match RedundantWhitespace /\s\+$\| \+\ze\t/
  
augroup RedundantWhitespace
    au!
    autocmd BufEnter <buffer> match RedundantWhitespace /\s\+$\| \+\ze\t/
    autocmd InsertEnter <buffer> match RedundantWhitespace /\s\+\%#\@<!$/
    autocmd InsertLeave <buffer> match RedundantWhitespace /\s\+$/
    autocmd BufLeave <buffer> call clearmatches()
    autocmd TermOpen,TermEnter <buffer> match none
augroup END
