call plug#begin()
Plug 'jlcrochet/vim-ruby'
Plug 'tpope/vim-rails'
Plug 'junegunn/fzf.vim'

Plug 'yuezk/vim-js'
Plug 'HerringtonDarkholme/yats.vim'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'w0rp/ale'
call plug#end()

hi Normal guibg=NONE ctermbg=NONE
hi NonText guibg=NONE ctermbg=NONE
hi SpecialKey ctermfg=69

" absolute line numbers, highlight
set number
set cursorline
" set relativenumber

" make searches always case insensitive
set ic

" make tabs always be 2 spaces
set expandtab
set tabstop=2 softtabstop=2 shiftwidth=2

set autoindent smartindent

" strip trailing spaces on save
function! <SID>StripTrailingWhitespaces()
  let l = line(".")
  let c = col(".")
  %s/\s\+$//e
  call cursor(l, c)
endfun
autocmd BufWritePre * :call <SID>StripTrailingWhitespaces()

" ale linting
let g:ale_fixers = {
\   'javascript': ['eslint'],
\   'ruby': ['rubocop'],
\ }

let g:ale_sign_error = '❌'
let g:ale_sign_warning = '⚠️'
let g:ale_fix_on_save = 1
let g:ale_ruby_rubocop_executable = 'bin/rubocop'

" Exit INSERT mode with jk
imap jk <ESC>

" Highlight column 80, wrap long lines
set colorcolumn=80
set wrap

" Display spaces, trailing spaces and control chars
set listchars=eol:$,tab:\|-,trail:=,space:·
set list

" Ignore case on search unless uppercase is found
set ignorecase
set smartcase

