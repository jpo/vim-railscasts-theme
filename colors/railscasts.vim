"
" Name:    railscasts.vim
" URL:     https://github.com/jpo/vim-railscasts-theme
" License: MIT <https://opensource.org/licenses/MIT>
"

set background=dark
hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "railscasts"

hi Normal                    guifg=#e4e4e4 guibg=#121212 ctermfg=254 ctermbg=233
hi Search                    guifg=#ffffff guibg=#5f5f87 gui=NONE ctermfg=15 ctermbg=60 cterm=NONE
hi IncSearch                 guifg=#121212 guibg=#ffdf5f gui=NONE ctermfg=233 ctermbg=221 cterm=NONE
hi CurSearch                 guifg=#121212 guibg=#ffdf5f gui=NONE ctermfg=233 ctermbg=221 cterm=NONE
hi Visual                    guibg=#5f5f87 ctermbg=60
hi LineNr                    guifg=#666666 ctermfg=242
hi Cursor                    guifg=#000000 guibg=#FFFFFF ctermfg=0 ctermbg=15
hi CursorLine                guibg=#1c1c1c gui=NONE ctermbg=234 cterm=NONE
hi CursorLineNr              guifg=#a9a8a8 gui=NONE ctermfg=248 cterm=NONE
hi ColorColumn               guibg=#1c1c1c ctermbg=234
hi CursorColumn              guibg=#1c1c1c ctermbg=234
hi VertSplit                 guifg=#444444 guibg=#121212 gui=NONE ctermfg=238 ctermbg=233 cterm=NONE
hi WinSeparator              guifg=#444444 guibg=#121212 gui=NONE ctermfg=238 ctermbg=233 cterm=NONE
hi SignColumn                guifg=#FFFFFF guibg=NONE ctermfg=15 ctermbg=NONE
hi NormalFloat               guifg=#e4e4e4 guibg=#1c1c1c ctermfg=254 ctermbg=234
hi FloatBorder               guifg=#666666 guibg=#1c1c1c ctermfg=242 ctermbg=234
hi FloatTitle                guifg=#ffc66d guibg=#1c1c1c gui=bold ctermfg=221 ctermbg=234 cterm=bold
hi WinBar                    guifg=#e4e4e4 guibg=#1c1c1c gui=bold ctermfg=254 ctermbg=234 cterm=bold
hi WinBarNC                  guifg=#a8a8a8 guibg=#1c1c1c gui=NONE ctermfg=248 ctermbg=234 cterm=NONE

" StatusLine
" Bold
hi User1                     guifg=#eeeeee guibg=#606060 gui=bold ctermfg=255 ctermbg=241 cterm=bold
" Yellow
hi User2                     guifg=#ffdf5f guibg=#606060 gui=bold ctermfg=221 ctermbg=241 cterm=bold
" Green
hi User3                     guifg=#5fff00 guibg=#606060 gui=bold ctermfg=82 ctermbg=241 cterm=bold
" Red
hi User4                     guifg=#ffd7d7 guibg=#606060 gui=bold ctermfg=224 ctermbg=241 cterm=bold
hi User5                     guifg=#e4e4e4 guibg=#606060 gui=bold ctermfg=254 ctermbg=241 cterm=bold
hi User6                     guifg=#e4e4e4 guibg=#606060 gui=bold ctermfg=254 ctermbg=241 cterm=bold
hi User7                     guifg=#e4e4e4 guibg=#606060 gui=bold ctermfg=254 ctermbg=241 cterm=bold
hi User8                     guifg=#e4e4e4 guibg=#606060 gui=bold ctermfg=254 ctermbg=241 cterm=bold
hi User9                     guifg=#e4e4e4 guibg=#606060 gui=bold ctermfg=254 ctermbg=241 cterm=bold
hi StatusLine                guifg=#e4e4e4 guibg=#606060 gui=NONE ctermfg=254 ctermbg=241 cterm=NONE
hi StatusLineNC              guifg=#a8a8a8 guibg=#303030 gui=NONE ctermfg=248 ctermbg=236 cterm=NONE
hi! link StatusLineTerm StatusLine
hi! link StatusLineTermNC StatusLineNC

" TabLine
" -------
hi TabLine                   guifg=#a8a8a8 guibg=#303030 gui=NONE ctermfg=248 ctermbg=236 cterm=NONE
hi TabLineFill               guifg=#a8a8a8 guibg=#1c1c1c gui=NONE ctermfg=248 ctermbg=234 cterm=NONE
hi TabLineSel                guifg=#ffffff guibg=#606060 gui=bold ctermfg=15 ctermbg=241 cterm=bold

" Folds
" -----
" line used for closed folds
hi Folded                    guifg=#ffffff guibg=#444444 gui=NONE ctermfg=15 ctermbg=238 cterm=NONE
hi! link FoldColumn SignColumn

" Invisible Characters
" ------------------
hi NonText                   guifg=#767676 gui=NONE cterm=NONE ctermfg=243
hi SpecialKey                guifg=#767676 gui=NONE cterm=NONE ctermfg=243
hi! link EndOfBuffer NonText
hi Conceal                   guifg=#767676 guibg=NONE gui=NONE ctermfg=243 ctermbg=NONE cterm=NONE

" Misc
" ----
" directory names and other special names in listings
hi Directory                 guifg=#87af5f gui=NONE ctermfg=107 cterm=NONE
hi WildMenu                  guifg=#121212 guibg=#87af5f gui=bold ctermfg=233 ctermbg=107 cterm=bold
hi QuickFixLine              guifg=#ffffff guibg=#5f5f87 gui=bold ctermfg=15 ctermbg=60 cterm=bold
hi ErrorMsg                  guifg=#ffffff guibg=#990000 gui=bold ctermfg=15 ctermbg=88 cterm=bold
hi MoreMsg                   guifg=#87af5f guibg=NONE gui=bold ctermfg=107 ctermbg=NONE cterm=bold
hi ModeMsg                   guifg=#e4e4e4 guibg=NONE gui=bold ctermfg=254 ctermbg=NONE cterm=bold
hi Question                  guifg=#87af5f guibg=NONE gui=bold ctermfg=107 ctermbg=NONE cterm=bold
hi OkMsg                     guifg=#87af5f guibg=NONE gui=NONE ctermfg=107 ctermbg=NONE cterm=NONE

" Popup Menu
" ----------
" normal item in popup
hi Pmenu                     guifg=#ffffff guibg=#444444 gui=NONE ctermfg=15 ctermbg=238 cterm=NONE
" selected item in popup
hi PmenuSel                  guifg=#000000 guibg=#87af5f gui=NONE ctermfg=0 ctermbg=107 cterm=NONE
" scrollbar in popup
hi PmenuSbar                 guifg=#ffffff guibg=#5A647E gui=NONE ctermfg=15 ctermbg=60 cterm=NONE
" thumb of the scrollbar in the popup
hi PmenuThumb                guifg=#ffffff guibg=#a8a8a8 gui=NONE ctermfg=15 ctermbg=248 cterm=NONE

" Code constructs
" ---------------
hi Comment                   guifg=#af875f ctermfg=137
hi Todo                      guifg=#df5f5f guibg=NONE gui=bold ctermfg=167 ctermbg=NONE cterm=bold
hi Constant                  guifg=#6D9CBE ctermfg=73
hi! link Boolean Constant
hi Error                     guifg=#FFFFFF guibg=#990000 ctermfg=15 ctermbg=88
hi WarningMsg                guifg=#ffaf00 guibg=NONE ctermfg=214 ctermbg=NONE
hi Identifier                guifg=#ffdf5f gui=NONE ctermfg=221 cterm=NONE
hi Function                  guifg=#ffc66d gui=NONE ctermfg=221 cterm=NONE
hi Keyword                   guifg=#af5f00 gui=NONE ctermfg=130 cterm=NONE
hi Operator                  guifg=#e4e4e4 gui=NONE ctermfg=254 cterm=NONE
hi Delimiter                 guifg=#a8a8a8 gui=NONE ctermfg=248 cterm=NONE
hi Number                    guifg=#87af5f ctermfg=107
hi Statement                 guifg=#af5f00 gui=NONE ctermfg=130 cterm=NONE
hi String                    guifg=#87af5f ctermfg=107
hi Title                     guifg=#FFFFFF ctermfg=15
hi Type                      guifg=#df5f5f gui=NONE ctermfg=167 cterm=NONE
hi PreProc                   guifg=#ff8700 ctermfg=208
hi Special                   guifg=#5faf5f ctermfg=71

" Diffs
" -----
hi DiffAdd                   guifg=#e4e4e4 guibg=#005f00 ctermfg=254 ctermbg=22
hi DiffDelete                guifg=#e4e4e4 guibg=#660000 gui=bold ctermfg=254 ctermbg=52 cterm=bold
hi DiffChange                guifg=#FFFFFF guibg=#870087 ctermfg=15 ctermbg=90
hi DiffText                  guifg=#FFFFFF guibg=#af0000 gui=bold ctermfg=15 ctermbg=124 cterm=bold

hi diffAdded                 guifg=#87af5f ctermfg=107
hi diffRemoved               guifg=#df5f5f ctermfg=167
hi Added                     guifg=#87af5f ctermfg=107
hi Removed                   guifg=#df5f5f ctermfg=167
hi Changed                   guifg=#6D9CBE ctermfg=73
hi diffNewFile               guifg=#FFFFFF guibg=NONE gui=bold ctermfg=15 ctermbg=NONE cterm=bold
hi diffFile                  guifg=#FFFFFF guibg=NONE gui=bold ctermfg=15 ctermbg=NONE cterm=bold

" Diagnostics (LSP)
" -----------------
hi DiagnosticError           guifg=#df5f5f guibg=NONE ctermfg=167 ctermbg=NONE
hi DiagnosticWarn            guifg=#ffaf00 guibg=NONE ctermfg=214 ctermbg=NONE
hi DiagnosticInfo            guifg=#6D9CBE guibg=NONE ctermfg=73 ctermbg=NONE
hi DiagnosticHint            guifg=#87d7af guibg=NONE ctermfg=115 ctermbg=NONE
hi DiagnosticOk              guifg=#87af5f guibg=NONE ctermfg=107 ctermbg=NONE
hi DiagnosticDeprecated      guifg=#a8a8a8 guibg=NONE guisp=#df5f5f gui=strikethrough ctermfg=248 ctermbg=NONE cterm=strikethrough
hi DiagnosticUnderlineError  guifg=NONE guibg=NONE guisp=#df5f5f gui=undercurl ctermfg=167 ctermbg=NONE cterm=underline
hi DiagnosticUnderlineWarn   guifg=NONE guibg=NONE guisp=#ffaf00 gui=undercurl ctermfg=214 ctermbg=NONE cterm=underline
hi DiagnosticUnderlineInfo   guifg=NONE guibg=NONE guisp=#6D9CBE gui=undercurl ctermfg=73 ctermbg=NONE cterm=underline
hi DiagnosticUnderlineHint   guifg=NONE guibg=NONE guisp=#87d7af gui=undercurl ctermfg=115 ctermbg=NONE cterm=underline
hi DiagnosticUnderlineOk     guifg=NONE guibg=NONE guisp=#87af5f gui=undercurl ctermfg=107 ctermbg=NONE cterm=underline


" Ruby
" ----
hi rubyTodo                  guifg=#df5f5f guibg=NONE gui=bold ctermfg=167 ctermbg=NONE cterm=bold
hi rubyClass                 guifg=#FFFFFF ctermfg=15
hi rubyConstant              guifg=#df5f5f ctermfg=167
hi rubyInterpolation         guifg=#FFFFFF ctermfg=15
hi rubyBlockParameter        guifg=#dfdfff ctermfg=189
hi rubyPseudoVariable        guifg=#ffdf5f ctermfg=221
hi rubyStringDelimiter       guifg=#87af5f ctermfg=107
hi rubyInstanceVariable      guifg=#dfdfff ctermfg=189
hi rubyPredefinedConstant    guifg=#df5f5f ctermfg=167
hi rubyLocalVariableOrMethod guifg=#dfdfff ctermfg=189

" Python
" ------
hi pythonExceptions          guifg=#ffaf87 ctermfg=216
hi pythonDoctest             guifg=#8787ff ctermfg=105
hi pythonDoctestValue        guifg=#87d7af ctermfg=115

" Mail
" ----
hi mailEmail                 guifg=#87af5f ctermfg=107 gui=italic cterm=underline
hi mailHeaderKey             guifg=#ffdf5f ctermfg=221
hi! link mailSubject mailHeaderKey

" Spell
" ----
hi SpellBad                  guifg=NONE guibg=NONE guisp=#df5f5f gui=undercurl ctermfg=167 ctermbg=NONE cterm=underline
hi SpellRare                 guifg=NONE guibg=NONE guisp=#df5f87 gui=undercurl ctermfg=168 ctermbg=NONE cterm=underline
hi SpellCap                  guifg=NONE guibg=NONE guisp=#dfdfff gui=undercurl ctermfg=189 ctermbg=NONE cterm=underline
hi SpellLocal                guifg=NONE guibg=NONE guisp=#5fafaf gui=undercurl ctermfg=73 ctermbg=NONE cterm=underline
hi MatchParen                guifg=#FFFFFF guibg=#005f5f ctermfg=15 ctermbg=23

" XML
" ---
hi xmlTag                    guifg=#dfaf5f ctermfg=179
hi xmlTagName                guifg=#dfaf5f ctermfg=179
hi xmlEndTag                 guifg=#dfaf5f ctermfg=179

" HTML
" ----
hi! link htmlTag              xmlTag
hi! link htmlTagName          xmlTagName
hi! link htmlEndTag           xmlEndTag

hi checkbox                  guifg=#808080 guibg=NONE gui=NONE ctermfg=244 ctermbg=NONE cterm=NONE
hi checkboxDone              guifg=#5fff00 guibg=NONE gui=bold ctermfg=82 ctermbg=NONE cterm=bold
hi checkboxNotDone           guifg=#5fafff guibg=NONE gui=bold ctermfg=75 ctermbg=NONE cterm=bold

" Treesitter (Neovim)
" -------------------
if has('nvim')
  hi @variable               guifg=#e4e4e4 ctermfg=254
  hi @variable.builtin       guifg=#ffdf5f ctermfg=221
  hi @variable.parameter     guifg=#dfdfff ctermfg=189
  hi @variable.member        guifg=#dfdfff ctermfg=189
  hi @property               guifg=#dfdfff ctermfg=189
  hi! link @constant         Constant
  hi! link @constant.builtin Constant
  hi! link @module           Type
  hi! link @string           String
  hi! link @string.escape    Special
  hi! link @string.special.symbol Constant
  hi! link @number           Number
  hi! link @boolean          Boolean
  hi! link @type             Type
  hi! link @type.builtin     Type
  hi! link @function         Function
  hi! link @function.builtin Function
  hi! link @function.method  Function
  hi! link @constructor      Type
  hi! link @keyword          Keyword
  hi! link @operator         Operator
  hi! link @punctuation      Delimiter
  hi! link @punctuation.special Special
  hi! link @comment          Comment
  hi! link @tag              xmlTag
  hi! link @tag.attribute    Identifier
  hi! link @tag.delimiter    Delimiter
  hi! link @diff.plus        Added
  hi! link @diff.minus       Removed
  hi! link @diff.delta       Changed
endif

" Terminal ANSI Colors
" --------------------
if has('nvim')
  let g:terminal_color_0  = '#1c1c1c'
  let g:terminal_color_1  = '#df5f5f'
  let g:terminal_color_2  = '#87af5f'
  let g:terminal_color_3  = '#dfaf5f'
  let g:terminal_color_4  = '#6d9cbe'
  let g:terminal_color_5  = '#af87d7'
  let g:terminal_color_6  = '#5fafaf'
  let g:terminal_color_7  = '#e4e4e4'
  let g:terminal_color_8  = '#666666'
  let g:terminal_color_9  = '#ff875f'
  let g:terminal_color_10 = '#87d7af'
  let g:terminal_color_11 = '#ffdf5f'
  let g:terminal_color_12 = '#87afff'
  let g:terminal_color_13 = '#dfdfff'
  let g:terminal_color_14 = '#87d7d7'
  let g:terminal_color_15 = '#ffffff'
elseif has('terminal')
  let g:terminal_ansi_colors = ['#1c1c1c', '#df5f5f', '#87af5f', '#dfaf5f', '#6d9cbe', '#af87d7', '#5fafaf', '#e4e4e4', '#666666', '#ff875f', '#87d7af', '#ffdf5f', '#87afff', '#dfdfff', '#87d7d7', '#ffffff']
endif
