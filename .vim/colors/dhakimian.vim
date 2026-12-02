" Vim color file
" Maintainer:   Daniel Hakimian <darahalian@gmail.com>
" Last Change:  2026-12-02

"set t_Co=256
"set notermguicolors
highlight clear
"colo vim
let g:colors_name="dhakimian"

" Daniel Hakimian's personal ViM colorscheme
"
" The default colors for a light background worked pretty well on a black
" background. At least, they looked a lot better to me than the default colors
" for a dark background, so the light bg colors are the ones I would use
" (except when doing vimdiff -- there the dark colors worked much better),
" though with a few minor changes that I would put in my .vimrc, like making
" comments a lighter blue and changing the fold color. As time went on, I
" ended up making quite a few more small modifications here and there to the
" default colors, and then at a certain point, there were enough differences
" that I decided I might as well just go all out and make a full colorscheme.
"
" This colorscheme is based heavily on the default light bg colorscheme,
" but designed for use on a black background; modified as such for better
" readability and what looks nice to me, taking advantage of the full 256
" color range instead of just the standard 16.

" But then I got a white desk, and the contrast between a white desk and a
" black screen was just a bit too much for my eyes, so I decided to give in
" and start getting used to a white screen, at least temporarily. It was clear
" from the start that, like before, the default colors were close, but not
" quite there, even on the white background they were designed for, so I gave
" them the same treatment as before, but this time for use on a white
" background. It's pretty much the same basic colorscheme as the dark version,
" just essentially inverting most of the grayscale colors, and with a few
" minor differences where necessary or fitting. It works okay, but for some
" things, like diff mode, the dark version currently still works better.


" TODO: sort hi statements in reasonable order

if &bg == 'light'
    hi   Normal       cterm=NONE       ctermfg=16    ctermbg=231         guifg=#000000    guibg=#ffffff
   "hi   Comment      cterm=NONE       ctermfg=63    ctermbg=NONE        guifg=#5f5fff    guibg=NONE
    hi   Comment      cterm=NONE       ctermfg=245   ctermbg=NONE        guifg=#8a8a8a    guibg=NONE
   "hi   MatchParen   cterm=NONE       ctermfg=NONE  ctermbg=254         guifg=NONE       guibg=#e4e4e4
    hi   MatchParen   cterm=bold       ctermfg=0     ctermbg=254         guifg=#000000    guibg=#e4e4e4
    hi   Constant     cterm=NONE       ctermfg=124   ctermbg=NONE        guifg=#af0000    guibg=NONE
   "hi   Constant     cterm=NONE       ctermfg=160   ctermbg=NONE        guifg=#d70000    guibg=NONE
    hi   String       cterm=NONE       ctermfg=28    ctermbg=NONE        guifg=#008700    guibg=NONE
    hi   Type         cterm=bold       ctermfg=40    ctermbg=NONE        guifg=#00d700    guibg=NONE
    hi   Function     cterm=NONE       ctermfg=93    ctermbg=NONE        guifg=#8700ff    guibg=NONE
    hi   Identifier   cterm=NONE       ctermfg=31    ctermbg=NONE        guifg=#0087af    guibg=NONE
    hi   Delimiter    cterm=NONE       ctermfg=200   ctermbg=NONE        guifg=#ff00d7    guibg=NONE
   "hi   Folded       cterm=bold       ctermfg=207   ctermbg=NONE        guifg=#ff5fff    guibg=NONE
   "hi   FoldColumn   cterm=bold       ctermfg=207   ctermbg=254         guifg=#ff5fff    guibg=#e4e4e4
    hi   Folded       cterm=bold       ctermfg=21    ctermbg=NONE        guifg=#0000ff    guibg=NONE
    hi   FoldColumn   cterm=bold       ctermfg=21    ctermbg=254         guifg=#0000ff    guibg=#e4e4e4
   "hi   LineNr       cterm=NONE       ctermfg=242   ctermbg=255         guifg=#666666    guibg=#eeeeee
    hi   LineNr       cterm=NONE       ctermfg=245   ctermbg=254         guifg=#8a8a8a    guibg=#e4e4e4
    hi   CursorLine   cterm=NONE       ctermfg=NONE  ctermbg=255         guifg=NONE       guibg=#eeeeee
   "hi   CursorLineNr cterm=NONE       ctermfg=130   ctermbg=NONE        guifg=#af5f00    guibg=NONE
    hi   CursorLineNr cterm=NONE       ctermfg=16    ctermbg=254         guifg=#000000    guibg=#e4e4e4
    hi   CursorColumn cterm=NONE       ctermfg=NONE  ctermbg=255         guifg=NONE       guibg=#eeeeee
    hi   ColorColumn  cterm=NONE       ctermfg=NONE  ctermbg=224         guifg=NONE       guibg=#ffd7d7
    hi   SpecialKey   cterm=NONE       ctermfg=248   ctermbg=NONE        guifg=#a8a8a8    guibg=NONE
    hi   Whitespace   cterm=NONE       ctermfg=248   ctermbg=NONE        guifg=#a8a8a8    guibg=NONE
    hi   NonText      cterm=bold       ctermfg=63    ctermbg=231         guifg=#5f5fff    guibg=#ffffff
    hi   Visual       cterm=NONE       ctermfg=NONE  ctermbg=253         guifg=NONE       guibg=#dadada
    hi   TabLine      cterm=underline  ctermfg=16    ctermbg=252         guifg=#000000    guibg=#d0d0d0
    hi   TabLineFill  cterm=NONE       ctermfg=NONE  ctermbg=244         guifg=NONE       guibg=#808080
    hi   TabLineSel   cterm=bold       ctermfg=16    ctermbg=NONE        guifg=#000000    guibg=NONE
    hi   StatusLine   cterm=bold       ctermfg=231   ctermbg=16          guifg=#ffffff    guibg=#000000
    hi   StatusLineNC cterm=NONE       ctermfg=16    ctermbg=251         guifg=#000000    guibg=#c6c6c6
"diff colors don't work quite as well here as with the dark version
    hi   DiffAdd      cterm=NONE       ctermfg=NONE  ctermbg=22          guifg=NONE       guibg=#005f00
    hi   DiffDelete   cterm=NONE       ctermfg=12    ctermbg=38          guifg=#0000ff    guibg=#00afd7
    hi   DiffChange   cterm=NONE       ctermfg=NONE  ctermbg=127         guifg=NONE       guibg=#af00af
    hi   DiffText     cterm=NONE       ctermfg=NONE  ctermbg=124         guifg=NONE       guibg=#af0000
    hi   SpellBad     cterm=NONE       ctermfg=231   ctermbg=197         guifg=#ffffff    guibg=#ff005f
    hi   SpellCap     cterm=NONE       ctermfg=231   ctermbg=27          guifg=#ffffff    guibg=#005fff
    hi   SpellLocal   cterm=NONE       ctermfg=231   ctermbg=45          guifg=#ffffff    guibg=#00d7ff
    hi   SpellRare    cterm=NONE       ctermfg=231   ctermbg=201         guifg=#ffffff    guibg=#ff00ff
    hi   TagPunct     cterm=NONE       ctermfg=33    ctermbg=NONE        guifg=#0087ff    guibg=NONE
    hi   Key          cterm=NONE       ctermfg=33    ctermbg=NONE        guifg=#0087ff    guibg=NONE

else "bg == 'dark'
    hi   Normal       cterm=NONE       ctermfg=249   ctermbg=16          guifg=#b2b2b2    guibg=#000000
    hi   Comment      cterm=NONE       ctermfg=243   ctermbg=NONE        guifg=#767676    guibg=NONE
   "hi   Comment      cterm=NONE       ctermfg=63    ctermbg=NONE        guifg=#5f5fff    guibg=NONE
   "hi   Comment      cterm=NONE       ctermfg=69    ctermbg=NONE        guifg=#5f87ff    guibg=NONE
   "hi   MatchParen   cterm=NONE       ctermfg=NONE  ctermbg=20          guifg=NONE       guibg=#0000d7
    hi   MatchParen   cterm=bold       ctermfg=255   ctermbg=235         guifg=#eeeeee    guibg=#262626
    hi   String       cterm=NONE       ctermfg=34    ctermbg=NONE        guifg=#00af00    guibg=NONE
   "hi   String       cterm=NONE       ctermfg=40    ctermbg=NONE        guifg=#00d700    guibg=NONE
   "hi   Type         cterm=NONE       ctermfg=46    ctermbg=NONE        guifg=#00ff00    guibg=NONE
    hi   Type         cterm=bold       ctermfg=40    ctermbg=NONE        guifg=#00d700    guibg=NONE
   "hi   Pmenu        cterm=NONE       ctermfg=233   ctermbg=177         guifg=#121212    guibg=#d787ff
   "hi   Pmenu        cterm=NONE       ctermfg=233   ctermbg=141         guifg=#121212    guibg=#af87ff
    hi   Pmenu        cterm=NONE       ctermfg=16    ctermbg=111         guifg=#000000    guibg=#87afff
   "hi   PmenuSel     cterm=NONE       ctermfg=233   ctermbg=252         guifg=#121212    guibg=#d0d0d0
    hi   PmenuSel     cterm=NONE       ctermfg=16    ctermbg=178         guifg=#000000    guibg=#d7af00
   "hi   PmenuSbar    cterm=NONE       ctermfg=NONE  ctermbg=139         guifg=NONE       guibg=#af87af
    hi   PmenuSbar    cterm=NONE       ctermfg=NONE  ctermbg=243         guifg=NONE       guibg=#767676
    hi   PmenuThumb   cterm=NONE       ctermfg=NONE  ctermbg=254         guifg=NONE       guibg=#e4e4e4
    hi   Function     cterm=NONE       ctermfg=135   ctermbg=NONE        guifg=#af5fff    guibg=NONE
    hi   Identifier   cterm=bold       ctermfg=38    ctermbg=NONE        guifg=#00afd7    guibg=NONE
    hi   Delimiter    cterm=NONE       ctermfg=214   ctermbg=NONE        guifg=#ffaf00    guibg=NONE
   "hi   Delimiter    cterm=NONE       ctermfg=208   ctermbg=NONE        guifg=#ff8700    guibg=NONE
    hi   Statement    cterm=NONE       ctermfg=130   ctermbg=NONE        guifg=#af5f00    guibg=NONE
   "hi   Operator     cterm=NONE       ctermfg=130   ctermbg=NONE        guifg=#af5f00    guibg=NONE
   "hi   Operator     cterm=NONE       ctermfg=88    ctermbg=NONE        guifg=#af5f00    guibg=NONE
    hi   Operator     cterm=NONE       ctermfg=94    ctermbg=NONE        guifg=#af5f00    guibg=NONE
   "hi   Constant     cterm=NONE       ctermfg=124   ctermbg=NONE        guifg=#af0000    guibg=NONE
    hi   Constant     cterm=NONE       ctermfg=160   ctermbg=NONE        guifg=#d70000    guibg=NONE
    hi   PreProc      cterm=NONE       ctermfg=207   ctermbg=NONE        guifg=#ff5fff    guibg=NONE
   "hi   PreProc      cterm=NONE       ctermfg=133   ctermbg=NONE        guifg=#af5faf    guibg=NONE
    hi   Special      cterm=NONE       ctermfg=201   ctermbg=NONE        guifg=#ff00ff    guibg=NONE
    hi   Folded       cterm=bold       ctermfg=207   ctermbg=NONE        guifg=#ff5fff    guibg=NONE
    hi   FoldColumn   cterm=bold       ctermfg=207   ctermbg=234         guifg=#ff5fff    guibg=#1c1c1c
   "hi   LineNr       cterm=NONE       ctermfg=242   ctermbg=233         guifg=#666666    guibg=#121212
   "hi   LineNr       cterm=NONE       ctermfg=240   ctermbg=235         guifg=#585858    guibg=#262626
    hi   LineNr       cterm=NONE       ctermfg=242   ctermbg=234         guifg=#666666    guibg=#1c1c1c
    hi   CursorLine   cterm=NONE       ctermfg=NONE  ctermbg=233         guifg=NONE       guibg=#121212
   "hi   CursorLineNr cterm=NONE       ctermfg=254   ctermbg=NONE        guifg=#e4e4e4    guibg=NONE
    hi   CursorLineNr cterm=NONE       ctermfg=251   ctermbg=234         guifg=#c6c6c6    guibg=#1c1c1c
    hi   CursorColumn cterm=NONE       ctermfg=NONE  ctermbg=233         guifg=NONE       guibg=#121212
    hi   ColorColumn  cterm=NONE       ctermfg=NONE  ctermbg=17          guifg=NONE       guibg=#00005f
    hi   NonText      cterm=NONE       ctermfg=63    ctermbg=232         guifg=#5f5fff    guibg=#080808
    hi   Visual       cterm=NONE       ctermfg=NONE  ctermbg=240         guifg=NONE       guibg=#585858
    hi   SpecialKey   cterm=NONE       ctermfg=20    ctermbg=233         guifg=#0000d7    guibg=#121212
    hi   Whitespace   cterm=NONE       ctermfg=20    ctermbg=233         guifg=#0000d7    guibg=#121212
    hi   Directory    cterm=NONE       ctermfg=63    ctermbg=NONE        guifg=#5f5fff    guibg=NONE
    hi   Title        cterm=NONE       ctermfg=190   ctermbg=NONE        guifg=#d7ff00    guibg=NONE
    hi   Modif        cterm=NONE       ctermfg=190   ctermbg=16          guifg=#d7ff00    guibg=#000000
    hi   TabLine      cterm=underline  ctermfg=16    ctermbg=247         guifg=#000000    guibg=#9e9e9e
    hi   TabLineFill  cterm=NONE       ctermfg=NONE  ctermbg=250         guifg=NONE       guibg=#bcbcbc
    hi   TabLineSel   cterm=bold       ctermfg=231   ctermbg=NONE        guifg=#ffffff    guibg=NONE
    hi   StatusLine   cterm=bold       ctermfg=16    ctermbg=231         guifg=#000000    guibg=#ffffff
    hi   StatusLineNC cterm=NONE       ctermfg=16    ctermbg=244         guifg=#000000    guibg=#808080
    hi   Question     cterm=NONE       ctermfg=40    ctermbg=NONE        guifg=#00d700    guibg=NONE
    hi   MoreMsg      cterm=NONE       ctermfg=40    ctermbg=NONE        guifg=#00d700    guibg=NONE
    hi   ModeMsg      cterm=bold       ctermfg=231   ctermbg=NONE        guifg=#ffffff    guibg=NONE
    hi   WarningMsg   cterm=NONE       ctermfg=160   ctermbg=NONE        guifg=#d70000    guibg=NONE
    hi   ErrorMsg     cterm=bold       ctermfg=231   ctermbg=124         guifg=#ffffff    guibg=#af0000
   if has('nvim')
       hi   Error        cterm=NONE       ctermfg=231   ctermbg=196         guifg=NvimLightGrey1 guibg=NvimDarkRed
   else
       hi   Error        cterm=NONE       ctermfg=231   ctermbg=196         guifg=#ffffff    guibg=#ff0000
   endif
    hi   Todo         cterm=NONE       ctermfg=16    ctermbg=231         guifg=#000000    guibg=#ffffff
   "hi   Search       cterm=NONE       ctermfg=NONE  ctermbg=156         guifg=NONE       guibg=#afff87
    hi   Search       cterm=NONE       ctermfg=NONE  ctermbg=229         guifg=NONE       guibg=#ffffaf
    hi   CurSearch    cterm=NONE       ctermfg=NONE  ctermbg=227         guifg=NONE       guibg=#ffff5f
   "hi   IncSearch    cterm=Reverse    ctermfg=NONE  ctermbg=NONE        guifg=NONE       guibg=NONE
    hi   IncSearch    cterm=NONE       ctermfg=0     ctermbg=11          guifg=#000000    guibg=#ffff00
    hi   DiffAdd      cterm=NONE       ctermfg=NONE  ctermbg=22          guifg=NONE       guibg=#005f00
    hi   DiffDelete   cterm=NONE       ctermfg=21    ctermbg=30          guifg=#0000ff    guibg=#008787
    hi   DiffChange   cterm=NONE       ctermfg=NONE  ctermbg=90          guifg=NONE       guibg=#870087
    hi   DiffText     cterm=NONE       ctermfg=NONE  ctermbg=88          guifg=NONE       guibg=#870000
    hi   SpellBad     cterm=NONE       ctermfg=16    ctermbg=160         guifg=#000000    guibg=#d70000
    hi   SpellCap     cterm=NONE       ctermfg=16    ctermbg=20          guifg=#000000    guibg=#0000d7
    hi   SpellLocal   cterm=NONE       ctermfg=16    ctermbg=45          guifg=#000000    guibg=#00d7ff
    hi   SpellRare    cterm=NONE       ctermfg=16    ctermbg=164         guifg=#000000    guibg=#d700d7
    hi   TagPunct     cterm=NONE       ctermfg=33    ctermbg=NONE        guifg=#0087ff    guibg=NONE
    hi   Key          cterm=NONE       ctermfg=33    ctermbg=NONE        guifg=#0087ff    guibg=NONE
endif
" Nice spaced out format courtesy of the column utility
" Select the lines in Visual mode and type this command:
" :'<,'>!column -t

hi clear NormalFloat
hi link NormalFloat Pmenu

" -- Highlight groups for vim-lsp plugin; keeping them defined just in case I
" -- want to use standard vim over nvim for something
" LSP highlighting (Same colors work for both light and dark schemes)
hi  LspReference         cterm=underline  ctermfg=NONE  ctermbg=NONE  guifg=NONE     guibg=NONE
hi  LspErrorHighlight    cterm=NONE       ctermfg=231   ctermbg=196   guifg=#ffffff  guibg=#ff0000
hi  LspErrorText         cterm=NONE       ctermfg=231   ctermbg=196   guifg=#ffffff  guibg=#ff0000
hi  LspWarningHighlight  cterm=NONE       ctermfg=16    ctermbg=208   guifg=#000000  guibg=#ff8700
hi  LspWarningText       cterm=NONE       ctermfg=16    ctermbg=208   guifg=#000000  guibg=#ff8700
hi  LspHintHighlight     cterm=NONE       ctermfg=NONE  ctermbg=159   guifg=NONE     guibg=#afffff
hi  LspHintText          cterm=NONE       ctermfg=NONE  ctermbg=159   guifg=NONE     guibg=#afffff
"hi LspInformationHighlight
"hi LspInformationText
"------------------------

"------ NeoVim builtin LSP highlight groups ------
"hi  DiagnosticError  ...
hi  DiagnosticWarn   cterm=NONE  ctermfg=208  ctermbg=NONE  guifg=#ff8700  guibg=NONE
"hi  DiagnosticHint   cterm=NONE  ctermfg=159  ctermbg=NONE  guifg=#afffff  guibg=NONE
hi  DiagnosticHint   cterm=NONE  ctermfg=Cyan  ctermbg=NONE guifg=Cyan     guibg=NONE
"hi  DiagnosticInfo   ...
hi  DiagnosticUnderlineError  cterm=NONE  ctermfg=231   ctermbg=196   guifg=#ffffff  guibg=#ff0000
"hi  DiagnosticUnderlineWarn   cterm=NONE  ctermfg=16    ctermbg=208  guifg=#000000  guibg=#ff8700
hi  DiagnosticUnderlineWarn   cterm=undercurl  ctermfg=NONE  ctermbg=NONE  guisp=Orange
"hi  DiagnosticUnderlineHint   cterm=NONE  ctermfg=NONE  ctermbg=253  guifg=NONE  guibg=#dadada
"hi  DiagnosticUnderlineHint   cterm=NONE  ctermfg=NONE  ctermbg=159  guifg=NONE  guibg=#afffff
hi  DiagnosticUnderlineHint   cterm=undercurl  ctermfg=NONE  ctermbg=NONE  guisp=Cyan
hi  DiagnosticUnderlineInfo   cterm=undercurl  ctermfg=NONE  ctermbg=NONE  guisp=Blue

hi  LspReferenceText   cterm=underline  ctermfg=NONE  ctermbg=NONE  gui=underline
hi  LspReferenceRead   cterm=underline  ctermfg=NONE  ctermbg=NONE  gui=underline
if &bg == "light"
    hi  LspReferenceWrite  cterm=underline  ctermfg=NONE  ctermbg=255   gui=underline  guifg=NONE  guibg=#eeeeee
else "bg == "dark"
    hi  LspReferenceWrite  cterm=underline  ctermfg=NONE  ctermbg=235   gui=underline  guifg=NONE  guibg=#262626
endif
"-------------------------------------------------
"
"------ LSP-related highlight groups from plugins ------
"-- vim-illuminate --
hi link IlluminatedWord       LspReferenceText
hi link IlluminatedWordText   LspReferenceText
hi link IlluminatedWordRead   LspReferenceRead
hi link IlluminatedWordWrite  LspReferenceWrite
"--------------------
"-- lsp_signature.nvim --
"hi LspSignatureActiveParameter cterm=NONE ctermfg=NONE ctermbg=189
hi link LspSignatureActiveParameter PmenuSel
"------------------------
"-- copilot --
hi   CopilotSuggestion cterm=NONE  ctermfg=19    ctermbg=NONE        guifg=#0000af    guibg=NONE
"hi   CopilotSuggestion cterm=NONE  ctermfg=122   ctermbg=NONE        guifg=#58cdae    guibg=NONE
"-------------
"-------------------------------------------------------

"""""""""""""""""""""""""""""""""""""""""""""""""""""
"~~~~~~ filetype plugin highlight group tweaks ~~~~~~
"---- base html / vim-js / vim-jsx-pretty ----
hi  link  htmlTag                  TagPunct
"hi  link  htmlTagName              Tag
hi  link  htmlTagName              Keyword
hi  link  htmlEndTag               TagPunct
hi  link  jsxOpenPunct             htmlTag
"hi  link  jsxTagName               htmlTagName
hi  link  jsxTagName               Tag
"hi  link  jsxCloseString           htmlEndTag
hi  link  jsxCloseString           htmlTag
hi  link  jsxClosePunct            htmlEndTag
hi  link  jsIdentifier             Identifier
hi  link  jsParens                 Delimiter
hi  link  jsBraces                 Delimiter
hi  link  jsBrackets               Delimiter
hi  link  jsxBraces                jsBraces
hi  link  jsComma                  Normal
"hi  link  jsSemicolon              Normal
"hi  link  jsClassName              Normal
"hi  link  jsNewClassName           Type
hi  link  jsNewClassName           Normal
hi  link  jsClass                  Type
hi  link  jsObjectKey              Key
hi  link  jsIdentifierProp         Key
"---------------------------------------------
"
"""""""""""""""""""""""""""""""""""""""""""""""""""""


" These are copied from after/syntax/php.vim, since changing the colorscheme
" within a buffer clears these highlight groups and doesn't reset them
hi link phpIfSingleEqual phpConditional
hi link phpSingleEqualCondition Error

"hi Cursor		
"hi CursorIM	
"hi VertSplit	
"hi IncSearch	
"hi VisualNOS	
"hi WildMenu	
"hi Menu		
"hi Scrollbar	
"hi Tooltip		

" syntax highlighting groups
"hi Underlined	
"hi Ignore		

" Very useful color chart that I've been using:
"   http://www.calmar.ws/vim/256-xterm-24bit-rgb-color-chart.html

" cool help screens
" :he group-name
" :he highlight-groups
" :he cterm-colors
