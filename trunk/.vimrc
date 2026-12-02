set nocompatible

"filetype on  " prevent vim from exiting with nonzero status for some reason
"filetype off                  " required

" Their 'sensible' settings don't seem to be very sensible for my patterns of use at least..
let g:polyglot_disabled = ['sensible']

if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
call plug#begin()
Plug 'junegunn/vim-plug'

Plug 'vim-scripts/camelcasemotion'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
"Plug 'dhruvasagar/vim-vinegar'
Plug 'preservim/nerdtree'
"Plug 'tpope/vim-dadbod'
Plug 'dhakimian/vim-db'
"Plug 'kristijanhusak/vim-dadbod-completion
Plug 'dhakimian/vim-db-completion'
Plug 'AndrewRadev/splitjoin.vim'
"Plug 'hhvm/vim-hack'
"Plug 'sheerun/vim-polyglot'
Plug 'vim-perl/vim-perl', { 'for': 'perl' }
Plug 'vim-scripts/dbext.vim'
Plug 'dhakimian/vim-autoclose'
"Plug 'mattn/emmet-vim'
"Plug 'olrtg/nvim-emmet'
Plug 'chazmcgarvey/vim-mermaid'
Plug 'yuezk/vim-js'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'neovim/nvim-lspconfig'
Plug 'ray-x/lsp_signature.nvim'
Plug 'nvim-lua/plenary.nvim'
"Plug 'jose-elias-alvarez/null-ls.nvim'
"Plug 'jose-elias-alvarez/typescript.nvim'
Plug 'RRethy/vim-illuminate'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'hrsh7th/nvim-cmp'
if (has('python') || has('python3'))
    Plug 'SirVer/ultisnips'
    Plug 'thomasfaingnaert/vim-lsp-snippets'
    Plug 'thomasfaingnaert/vim-lsp-ultisnips'
    Plug 'mlaursen/vim-react-snippets'
    Plug 'quangnguyen30192/cmp-nvim-ultisnips'
else
    Plug 'garbas/vim-snipmate'
    Plug 'MarcWeber/vim-addon-mw-utils' "required for snipmate
    Plug 'tomtom/tlib_vim' "required for snipmate
endif
Plug 'honza/vim-snippets'
Plug 'github/copilot.vim'
"Plug 'iamkarasik/sonarqube.nvim'

call plug#end()

"syntax enable
"filetype plugin indent on
try
    set bg=dark | colo dhakimian
    com! Dark set bg=dark | colo dhakimian
    com! Light set bg=light | colo dhakimian
catch /^Vim\%((\a\+)\)\=:E185/
    set t_Co=16
    colo delek "This is the most bearable default colorscheme I've found (but only when colors are limited)
endtry
"com! JSONFormat %!python3 -m json.tool    (`%!jq .` is a simpler alternative)
runtime! macros/matchit.vim
set omnifunc=syntaxcomplete#Complete
set completefunc=functions#UltiSnipsComplete
set dictionary=/usr/share/dict/words
set copyindent
set timeoutlen=250
set ttimeoutlen=10
set wildmode=longest,list,full
set wildmenu
set completeopt=longest,menuone,noselect
set backspace=indent,eol
set tabstop=4
set shiftwidth=4
set ruler
set showtabline=2
set laststatus=2
"set statusline=%<%f%y\ %m%r%=%-14.(%l,%c%V%)\ %P
set statusline=%<%f\ %y\ %#Modif#%m%r%*%=%-14.(%l,%c%V%)\ %P
" These settings are toggled as a group through the ToggleMetaChars function
" defined further down. The values here are their initial/default state.
set nu
set list
set signcolumn=number
set foldcolumn=0
if has('nvim')
    set foldcolumn=auto
endif
""""""
set cursorlineopt=number
set cursorline
set listchars=tab:\|\ ,trail:·,precedes:<,extends:>,nbsp:+
set virtualedit=block
set splitright
set splitbelow
set nofileignorecase
set ignorecase
set smartcase
set incsearch
if has('nvim')
    set inccommand=nosplit
endif
set showcmd
set nostartofline
set nohid
set mouse=
noremap <F1> <nop>
noremap K <nop>
"nn <silent> K :LspHover<CR>
"nn <silent> ]e :LspNextError<CR>
"nn <silent> ]r :LspNextReference<CR>
"nn <silent> [e :LspPreviousError<CR>
"nn <silent> [r :LspPreviousReference<CR>
nn <silent> ]r :lua require"illuminate".goto_next_reference()<CR>
nn <silent> [r :lua require"illuminate".goto_prev_reference()<CR>

if !has('nvim')
    set pastetoggle=<F2>
endif
nn <Tab> gt
nn <S-Tab> gT
no Y y$
"for vim-surround
nmap S ys

if !has('nvim')
	set viminfo='10,\"100,:20,%,n~/.viminfo
endif
set undofile
set undodir=~/.vim/undo_history
set undolevels=1000
set undoreload=10000
let mapleader=" "
nn <Space> <nop>
nn <Leader><Leader> :nohl<CR>
nn <Leader>h <C-w><C-h>
nn <Leader>j <C-w><C-j>
nn <Leader>k <C-w><C-k>
nn <Leader>l <C-w><C-l>
"no <Leader>c :set nu! list!<CR>
no <Leader>c :call ToggleMetaChars()<CR>
no <Leader>cl :call ToggleCursorLine()<CR>
no <Leader>p <C-w><C-z>
"no <Leader>e :Lexplore<CR>
no <Leader>e :NERDTreeToggle<CR>
no <Leader>f :NERDTreeFind<CR>
"prevent accidental Joins when quickly defining a selection with shift-V (DOuble INitial CAps problem)
"unfortunately, also prevents multi-line Joins of all visually selected lines using the default keybind..
vn J j
vn K k
"..so, restore ability to do multi-line Joins of all visually selected lines with new bind
vn <Leader>J J
" Move the cursor back to where it was when the visually selected block was
" yanked, instead of always jumping to the top.
vn y ygv

let g:splitjoin_split_mapping = ''
let g:splitjoin_join_mapping = ''
nmap <Leader>J :SplitjoinSplit<Cr>
nmap <Leader>K :SplitjoinJoin<Cr>

let g:AutoCloseProtectedRegions = ["Comment", "Character"]
let g:AutoCloseExpandSpace = 2 "Expand space inside non-quote empty pairs
" Press Tab immediately after finishing typing an opening HTML/XML tag to insert the matching close tag after the cursor.
" Should work for all tag names including those with punctuation or other characters, even with attributes, regardless of
" whether there is existing text after the cursor, as long as the beginning and end of the opening tag are on the same line.
inoremap ><Tab> <space>>F<yEf>Xa0>F<a/hi
"<span><p_</span>
"<a href="asdf"_
"<React.strict prop="blah"_
"----
"With this mapping, typing > and then Tab in insert mode in the above examples
"will produce the below results (the _ in each denotes cursor position)
"----
"<span><p>_</p></span>
"<a href="asdf">_</a>
"<React.strict prop="blah">_</React.strict>

let g:copilot_no_tab_map = v:true
let g:copilot_filetypes = { '*': v:false }  "Don't turn on copilot automatically; force manual activation instead
imap <silent><script><expr> <C-J> copilot#Accept("\<CR>")
imap <C-G> <Plug>(copilot-suggest)
no <leader>cp :Copilot panel<CR>
no <leader>cpe :let b:copilot_enabled = v:true<CR>
no <leader>cpd :let b:copilot_enabled = v:false<CR>

"let g:UltiSnipsSnippetsDir = '~/.vim/UltiSnips'
let g:UltiSnipsSnippetDirectories = ['UltiSnips']
let g:UltiSnipsExpandTrigger = '<tab>'
"let g:UltiSnipsJumpForwardTrigger = '<c-j>'
"let g:UltiSnipsJumpBackwardTrigger = '<c-k>'
let g:UltiSnipsJumpForwardTrigger = '<tab>'
let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'
"let g:UltiSnipsListSnippets = ''
let g:UltiSnipsEditSplit = 'tabdo'
let g:snipMate = { 'snippet_version' : 1 }


"let g:lsp_virtual_text_enabled = 0
"let g:lsp_diagnostics_echo_cursor = 1
"let g:lsp_signs_enabled = 1
"let g:lsp_signs_error = {'text': '✗'}
"let g:lsp_signs_warning = {'text': '‼'}
""let g:lsp_signs_hint = {'text': '💡'}

"let g:asyncomplete_auto_popup = 0
"imap <c-n> <Plug>(asyncomplete_force_refresh)

"let g:mucomplete#chains = {
"    \ 'default' : ['omni', 'ulti', 'keyn', 'c-n', 'dict', 'uspl'],
"    \ 'vim'     : ['cmd',  'ulti', 'keyn', 'c-n']
"    \ }
"imap <c-n> <plug>(MUcompleteFwd)
"imap <c-p> <plug>(MUcompleteBwd)

" Toggle the presence of certain 'meta' characters that are not part of the
" buffer text, but are displayed in the window as text alongside or in place
" of the actual text (line numbers, whitespace stand-ins, LSP diagnostic
" messages, foldcolumn). These are useful while editing, but it is also nice
" to be able to turn them off for easier copypasting or just to view the file
" contents with less embellishment. (I know you can yank into *, at least when
" running locally, but that doesn't work over ssh)
function! ToggleMetaChars()
    if exists('w:showMetaChars') && w:showMetaChars == 0
        let w:showMetaChars = 1
        setlocal nu list scl=number
        let &fdc = w:fdcbck
        if has('nvim')
            lua vim.diagnostic.show(nil, 0)
        endif
    else
        "save the value of fdc to be able to restore to whatever it was set to
        let w:fdcbck = &fdc
        let w:showMetaChars = 0
        setlocal nonu nolist scl=no fdc=0
        if has('nvim')
            lua vim.diagnostic.hide(nil, 0)
        endif
    endif
endfunc

" With cursorline enabled and set to 'number' by default, it becomes more of
" an effort to toggle highlighting on the line itself, so this function was
" added to make that simpler (and able to be keybound, too)
function! ToggleCursorLine()
    if &cursorline && &cursorlineopt == 'number'
        setlocal cursorlineopt=both
    elseif &cursorline && &cursorlineopt == 'both'
        setlocal cursorlineopt=number
    endif
endfunc

" If buffer modified, update any 'Last modified: ' in the first 20 lines.
" 'Last modified: ' can have up to 10 characters before it (they are retained).
" Restores cursor and window position using save_cursor variable.
function! LastModified()
    if &modified
        let save_cursor = getpos(".")
        let n = min([20, line("$")])
        keepjumps exe '1,' . n . 's#^\(.\{,10}Last \(modified\|changed\?\):\s\+\).*#\1' .
                    \ strftime('%Y-%m-%d') . '#ei'
        call histdel('search', -1)
        call setpos('.', save_cursor)
    endif
endfunc

"Credit: https://stackoverflow.com/a/30101152
function! DeleteHiddenBuffers()
    let tpbl=[]
    let closed = 0
    call map(range(1, tabpagenr('$')), 'extend(tpbl, tabpagebuflist(v:val))')
    for buf in filter(range(1, bufnr('$')), 'bufexists(v:val) && index(tpbl, v:val)==-1')
        if getbufvar(buf, '&mod') == 0
            silent execute 'bwipeout' buf
            let closed += 1
        endif
    endfor
    echo "Closed ".closed." hidden buffers"
endfunc

"Credit: https://stackoverflow.com/a/37040415
function! SynGroup()
    let l:s = synID(line('.'), col('.'), 1)
    echo synIDattr(l:s, 'name') . ' -> ' . synIDattr(synIDtrans(l:s), 'name')
endfunc
"Credit: https://stackoverflow.com/a/58244921
function! SynStack ()
    for i1 in synstack(line("."), col("."))
        let i2 = synIDtrans(i1)
        let n1 = synIDattr(i1, "name")
        let n2 = synIDattr(i2, "name")
        echo n1 "->" n2
    endfor
endfunc

function! InitDB()
    """source ~/.vim/db_connections.vim
    source ~/.vim/dbext_settings.vim
    "l:dbext_settings_file_resolved = system('mktemp')
    "execute '!op inject -i ~/.vim/dbext_settings.vim.tpl -o ' . l:dbext_settings_file_resolved
    "execute 'source ' . l:dbext_settings_file_resolved
    "execute '!rm ' . l:dbext_settings_file_resolved
    xnoremap <expr> <Plug>(DBExe)     db#op_exec()
    nnoremap <expr> <Plug>(DBExe)     db#op_exec()
    nnoremap <expr> <Plug>(DBExeLine) db#op_exec() . '_'
    xmap <leader>db  <Plug>(DBExe)
    nmap <leader>db  <Plug>(DBExe)
    omap <leader>db  <Plug>(DBExe)
    nmap <leader>dbl <Plug>(DBExeLine)
    nmap <leader>dbu :echo db#resolve('')<CR>
    "TODO:  <cword>  st  sdt  (copy dbext maps with DB)
endfunction

function! LoadDBFromModeline()
    "let dbcon = matchstr(getline(1), '# *dbconn\?=\zs\S\+\ze\s*')
    let profile = matchstr(getline(1), '# *\zsdbext:profile=\S\+\ze\s*')
    "if !empty(dbcon) && exists("g:dbcon_".dbcon)
    "    exe "DB b:db = g:dbcon_".dbcon
    "elseif !empty(profile)
    if !empty(profile)
        exe "DB b:db = ".profile
    endif
endfunc

"Replacing this previous method with the one provided at :help last-position-jump
""" Return the cursor to the position it was in when the buffer was last closed 
""function! ResCur()
""  if line("'\"") <= line("$")
""    normal! g`"
""    return 1
""  endif
""endfunction

augroup general
    au!
    "au BufWinEnter * call ResCur()
    "Replacing this previous method with the one provided at :help last-position-jump
    au BufReadPost *
                \ if line("'\"") > 1 && line("'\"") <= line("$") && &ft !~# 'commit'
                \ |   exe "normal! g`\""
                \ | endif
    au BufWritePre * call LastModified()
augroup END

augroup myfiletype
    au!
    au BufRead,BufNewFile *.rkt,*.rktl set filetype=racket
    au BufRead,BufNewFile *.pl6,*.p6 set filetype=perl6
    au BufRead,BufNewFile *.md set filetype=markdown
    au BufRead,BufNewFile Dockerfile* set filetype=dockerfile
    let g:xml_syntax_folding=1
    au FileType xml setlocal foldmethod=syntax
    au FileType qf nnoremap <buffer> <Leader><Enter> <C-W><Enter><C-W>T
    "Don't treat the $ at the start of php variables as part of the same vim 'word'
    "(this was the default behavior up until a neovim update, and I prefer it this way)
    au FileType php setlocal iskeyword-=$
augroup END



augroup database
    au!
    au BufReadPre ~/work/dbext/*,~/work/database/*  ++once call InitDB()
    au BufReadPost ~/work/dbext/*,~/work/database/* call LoadDBFromModeline()
    "au BufReadPost ~/work/dbext/*,~/work/database/* lua require('cmp').setup.buffer({ sources = {{ name = 'vim-dadbod-completion' }} })
    au BufReadPost ~/work/dbext/*,~/work/database/* setlocal omnifunc=vim_dadbod_completion#omni
augroup END

augroup misc
    au!
    au BufEnter NERD_tree_* setlocal cursorlineopt=both nocursorcolumn


    "Doing this through vim-illuminate instead
    "autocmd CursorHold  <buffer> lua vim.lsp.buf.document_highlight()
    ""autocmd CursorHoldI <buffer> lua vim.lsp.buf.document_highlight()
    "autocmd CursorMoved <buffer> lua vim.lsp.buf.clear_references()

    "call asyncomplete#register_source(asyncomplete#sources#buffer#get_source_options({
    "    \ 'name': 'buffer',
    "    \ 'whitelist': ['*'],
    "    \ 'blacklist': ['go'],
    "    \ 'completor': function('asyncomplete#sources#buffer#completor'),
    "    \ }))
    "
    "if (has('python') || has('python3'))
    "    call asyncomplete#register_source(asyncomplete#sources#ultisnips#get_source_options({
    "        \ 'name': 'ultisnips',
    "        \ 'whitelist': ['*'],
    "        \ 'completor': function('asyncomplete#sources#ultisnips#completor'),
    "        \ }))
    "endif
augroup END

augroup projects
    au!
    au BufRead,BufNewFile ~/work/dev-ui/*.{js,jsx} setlocal colorcolumn=81 foldmethod=syntax
    au BufRead,BufNewFile ~/work/platform-api/*.{js,jsx} setlocal colorcolumn=101 foldmethod=syntax
augroup END


"inoremap <silent> <expr> <CR> (pumvisible() ? "\<C-Y>" : "\<CR>")

if has('nvim')

    """"lua print(#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR }))
    """"lua =#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
    """"
    """"#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR }) + #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN  })
    """"#vim.diagnostic.get(0, { severity = { min = vim.diagnostic.severity.WARN } })
    function! DiagCount()
        echohl DiagnosticError | echon "E:" | echohl None | echon luaeval('#vim.diagnostic.get(0, { severity=vim.diagnostic.severity.ERROR })')
        echohl DiagnosticWarn | echon "  W:" | echohl None | echon luaeval('#vim.diagnostic.get(0, { severity=vim.diagnostic.severity.WARN })')
        echohl DiagnosticHint | echon "  H:" | echohl None | echon luaeval('#vim.diagnostic.get(0, { severity=vim.diagnostic.severity.HINT })')
        echohl DiagnosticInfo | echon "  I:" | echohl None | echon luaeval('#vim.diagnostic.get(0, { severity=vim.diagnostic.severity.INFO })')
        "lua print("E:" .. (#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })) .. " W:" .. (#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })) .. " H:" .. (#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT })) ..  " I:" .. (#vim.diagnostic.get(0, { severity = vim.diagnostic.severity.INFO })))
    endfunction
    nn <Leader>dc :call DiagCount()<CR>

    lua require('nvim-cmp')
    "lua require('config-old')
    lua require('config')
    lua require('vim-illuminate-cfg')
    "lua require('null-ls-cfg')

endif

" vim:set et sts=0 sw=4 ts=4 tw=78: "
