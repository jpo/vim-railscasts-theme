" Railscasts colorscheme for Vim & Neovim
" URL: https://github.com/jpo/vim-railscasts-theme
" License: MIT <https://opensource.org/licenses/MIT>

if has('nvim')
  lua require('railscasts').load()
  finish
endif

" ---------------------------------------------------------------------------
" Standalone Vim 8 / 9 implementation
" ---------------------------------------------------------------------------

let s:save_cpo = &cpo
set cpo&vim

if exists('g:colors_name')
  hi clear
endif

if exists('syntax_on')
  syntax reset
endif

set background=dark
let g:colors_name = 'railscasts'

" User options (matching Neovim config defaults)
let s:transparent     = get(g:, 'railscasts_transparent', 0)
let s:dim_inactive    = get(g:, 'railscasts_dim_inactive', 0)
let s:italic_comments = get(g:, 'railscasts_italic_comments', 1)
let s:italic_keywords = get(g:, 'railscasts_italic_keywords', 0)
let s:terminal_colors = get(g:, 'railscasts_terminal_colors', 1)

" Palette: [gui_hex, cterm_256]
" Strictly matched to lua/railscasts/palette.lua
let s:p = {
      \ 'none':                ['NONE',    'NONE'],
      \ 'accent':              ['#FFC66D', '221'],
      \ 'selection':           ['#5F5F87', '60'],
      \ 'muted':               ['#AF875F', '137'],
      \ 'bg':                  ['#121212', '233'],
      \ 'bg_dark':             ['#0D0D0D', '232'],
      \ 'bg_darker':           ['#080808', '232'],
      \ 'bg_light':            ['#1C1C1C', '234'],
      \ 'fg':                  ['#E4E4E4', '254'],
      \ 'fg_dark':             ['#A8A8A8', '248'],
      \ 'fg_light':            ['#D0D0D0', '252'],
      \ 'fg_bright':           ['#FFFFFF', '231'],
      \ 'red':                 ['#DF5F5F', '167'],
      \ 'yellow':              ['#FFC66D', '221'],
      \ 'orange':              ['#CC7833', '173'],
      \ 'preproc':             ['#FF8700', '208'],
      \ 'green':               ['#87AF5F', '107'],
      \ 'special':             ['#5FAF5F', '71'],
      \ 'cyan':                ['#5FAFAF', '73'],
      \ 'blue':                ['#6D9CBE', '73'],
      \ 'magenta':             ['#B6B3EB', '146'],
      \ 'brown':               ['#876A4E', '95'],
      \ 'bright_red':          ['#FF875F', '209'],
      \ 'bright_yellow':       ['#FFDF5F', '221'],
      \ 'bright_green':        ['#87D7AF', '115'],
      \ 'bright_cyan':         ['#87D7D7', '116'],
      \ 'bright_blue':         ['#87AFFF', '111'],
      \ 'bright_magenta':      ['#DFDFFF', '189'],
      \ 'cursor':              ['#FFFFFF', '231'],
      \ 'selection_fg':        ['#FFFFFF', '231'],
      \ 'bg_search':           ['#54442B', '238'],
      \ 'border':              ['#524233', '238'],
      \ 'gutter':              ['#656565', '241'],
      \ 'indent_guide':        ['#333333', '236'],
      \ 'indent_guide_active': ['#896C40', '95'],
      \ 'bg_fold':             ['#1B1B1B', '234'],
      \ 'diff_add':            ['#252B1E', '22'],
      \ 'diff_delete':         ['#331E1E', '52'],
      \ 'diff_change':         ['#1F252A', '236'],
      \ 'diff_text':           ['#54442B', '58'],
      \ }

let s:bg            = s:transparent ? s:p.none : s:p.bg
let s:bg_nc         = s:transparent ? s:p.none : (s:dim_inactive ? s:p.bg_dark : s:p.bg)
let s:bg_statusline = s:transparent ? s:p.none : s:p.bg_dark
let s:bg_statusnc   = s:transparent ? s:p.none : s:p.bg_darker
let s:comment_style = s:italic_comments ? 'italic' : 'NONE'
let s:keyword_style = s:italic_keywords ? 'italic' : 'NONE'

function! s:hi(group, fg, bg, ...) abort
  let l:attr = a:0 >= 1 ? a:1 : 'NONE'
  let l:sp   = a:0 >= 2 ? a:2 : s:p.none
  let l:cmd  = 'highlight ' . a:group
        \ . ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
        \ . ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]
        \ . ' gui='   . l:attr  . ' cterm='   . (l:attr ==# 'undercurl' ? 'underline' : l:attr)
  if l:sp[0] !=# 'NONE'
    let l:cmd .= ' guisp=' . l:sp[0]
  endif
  execute l:cmd
endfunction

" ---------------------------------------------------------------------------
" Editor UI
" ---------------------------------------------------------------------------
call s:hi('Normal',         s:p.fg,           s:bg)
call s:hi('NormalNC',       s:dim_inactive ? s:p.fg_light : s:p.fg, s:bg_nc)
call s:hi('ColorColumn',    s:p.none,         s:p.bg_light)
call s:hi('Conceal',        s:p.fg_dark,      s:p.none)
call s:hi('Cursor',         s:p.bg,           s:p.cursor)
call s:hi('lCursor',        s:p.bg,           s:p.cursor)
call s:hi('CursorIM',       s:p.bg,           s:p.cursor)
call s:hi('CursorColumn',   s:p.none,         s:p.bg_light)
call s:hi('CursorLine',     s:p.none,         s:p.bg_light)
call s:hi('CursorLineNr',   s:p.accent,       s:p.bg_light, 'bold')
call s:hi('CursorLineFold', s:p.accent,       s:p.bg_light)
call s:hi('CursorLineSign', s:p.none,         s:p.bg_light)

call s:hi('Directory',      s:p.green,        s:p.none)
call s:hi('DiffAdd',        s:p.none,         s:p.diff_add)
call s:hi('DiffChange',     s:p.none,         s:p.diff_change)
call s:hi('DiffDelete',     s:p.red,          s:p.diff_delete)
call s:hi('DiffText',       s:p.fg_bright,    s:p.diff_text, 'bold')
call s:hi('EndOfBuffer',    s:p.bg_light,     s:p.none)
call s:hi('ErrorMsg',       s:p.red,          s:p.none, 'bold')
call s:hi('VertSplit',      s:p.border,       s:p.none)
call s:hi('Folded',         s:p.fg_light,     s:p.bg_fold)
call s:hi('FoldColumn',     s:p.gutter,       s:bg)
call s:hi('SignColumn',     s:p.gutter,       s:bg)
call s:hi('Substitute',     s:p.bg_darker,    s:p.preproc, 'bold')

call s:hi('LineNr',         s:p.gutter,       s:p.none)
call s:hi('LineNrAbove',    s:p.gutter,       s:p.none)
call s:hi('LineNrBelow',    s:p.gutter,       s:p.none)
call s:hi('MatchParen',     s:p.fg_bright,    s:p.selection, 'bold')
call s:hi('ModeMsg',        s:p.fg_light,     s:p.none, 'bold')
call s:hi('MoreMsg',        s:p.green,        s:p.none, 'bold')
call s:hi('NonText',        s:p.indent_guide_active, s:p.none)

call s:hi('Pmenu',          s:p.fg,           s:p.bg_dark)
call s:hi('PmenuSel',       s:p.selection_fg, s:p.selection, 'bold')
call s:hi('PmenuSbar',      s:p.none,         s:p.bg_dark)
call s:hi('PmenuThumb',     s:p.none,         s:p.brown)
call s:hi('PmenuKind',      s:p.accent,       s:p.bg_dark)
call s:hi('PmenuKindSel',   s:p.bright_yellow, s:p.selection, 'bold')
call s:hi('PmenuExtra',     s:p.fg_dark,      s:p.bg_dark)
call s:hi('PmenuExtraSel',  s:p.fg_light,     s:p.selection)
call s:hi('PmenuMatch',     s:p.bright_yellow, s:p.bg_dark, 'bold')
call s:hi('PmenuMatchSel',  s:p.bright_yellow, s:p.selection, 'bold')

call s:hi('Question',       s:p.green,        s:p.none, 'bold')
call s:hi('QuickFixLine',   s:p.none,         s:p.selection, 'bold')
call s:hi('Search',         s:p.fg_bright,    s:p.bg_search)
call s:hi('IncSearch',      s:p.bg_darker,    s:p.accent, 'bold')
call s:hi('CurSearch',      s:p.bg_darker,    s:p.bright_yellow, 'bold')
call s:hi('SpecialKey',     s:p.fg_dark,      s:p.none)

call s:hi('SpellBad',       s:p.none,         s:p.none, 'undercurl', s:p.red)
call s:hi('SpellCap',       s:p.none,         s:p.none, 'undercurl', s:p.bright_magenta)
call s:hi('SpellLocal',     s:p.none,         s:p.none, 'undercurl', s:p.cyan)
call s:hi('SpellRare',      s:p.none,         s:p.none, 'undercurl', s:p.magenta)

call s:hi('StatusLine',     s:p.fg,           s:bg_statusline)
call s:hi('StatusLineNC',   s:p.fg_dark,      s:bg_statusnc)
call s:hi('StatusLineTerm', s:p.fg,           s:bg_statusline)
call s:hi('StatusLineTermNC', s:p.fg_dark,    s:bg_statusnc)
call s:hi('TabLine',        s:p.fg_dark,      s:p.bg_darker)
call s:hi('TabLineFill',    s:p.none,         s:p.bg_darker)
call s:hi('TabLineSel',     s:p.fg_bright,    s:p.bg_light, 'bold')

call s:hi('Title',          s:p.accent,       s:p.none, 'bold')
call s:hi('Visual',         s:p.none,         s:p.selection)
call s:hi('VisualNOS',      s:p.none,         s:p.selection)
call s:hi('WarningMsg',     s:p.yellow,       s:p.none, 'bold')
call s:hi('WildMenu',       s:p.selection_fg, s:p.selection, 'bold')
call s:hi('Terminal',       s:p.fg,           s:bg)

" ---------------------------------------------------------------------------
" Standard Syntax (Classic Railscasts Roles)
" ---------------------------------------------------------------------------
call s:hi('Comment',        s:p.muted,        s:p.none, s:comment_style)

call s:hi('Constant',       s:p.blue,         s:p.none)
call s:hi('String',         s:p.green,        s:p.none)
call s:hi('Character',      s:p.bright_green, s:p.none)
call s:hi('Number',         s:p.green,        s:p.none)
call s:hi('Boolean',        s:p.blue,         s:p.none)
call s:hi('Float',          s:p.green,        s:p.none)

call s:hi('Identifier',     s:p.fg,           s:p.none)
call s:hi('Function',       s:p.accent,       s:p.none)

call s:hi('Statement',      s:p.orange,       s:p.none, s:keyword_style)
call s:hi('Conditional',    s:p.orange,       s:p.none, s:keyword_style)
call s:hi('Repeat',         s:p.orange,       s:p.none, s:keyword_style)
call s:hi('Label',          s:p.orange,       s:p.none)
call s:hi('Operator',       s:p.fg_light,     s:p.none)
call s:hi('Keyword',        s:p.orange,       s:p.none, s:keyword_style)
call s:hi('Exception',      s:p.red,          s:p.none, s:keyword_style)

call s:hi('PreProc',        s:p.preproc,      s:p.none)
call s:hi('Include',        s:p.orange,       s:p.none)
call s:hi('Define',         s:p.orange,       s:p.none)
call s:hi('Macro',          s:p.preproc,      s:p.none)
call s:hi('PreCondit',      s:p.orange,       s:p.none)

call s:hi('Type',           s:p.red,          s:p.none)
call s:hi('StorageClass',   s:p.orange,       s:p.none, s:keyword_style)
call s:hi('Structure',      s:p.red,          s:p.none)
call s:hi('Typedef',        s:p.red,          s:p.none)

call s:hi('Special',        s:p.special,      s:p.none)
call s:hi('SpecialChar',    s:p.special,      s:p.none)
call s:hi('Tag',            s:p.accent,       s:p.none)
call s:hi('Delimiter',      s:p.fg_dark,      s:p.none)
call s:hi('SpecialComment', s:p.fg_light,     s:p.none, 'italic')
call s:hi('Debug',          s:p.preproc,      s:p.none)

call s:hi('Underlined',     s:p.none,         s:p.none, 'underline')
call s:hi('Ignore',         s:p.fg_dark,      s:p.none)
call s:hi('Error',          s:p.red,          s:p.none)
call s:hi('Todo',           s:p.bg_darker,    s:p.accent, 'bold')

" Diff & Git
call s:hi('diffAdded',         s:p.green,     s:p.none)
call s:hi('diffRemoved',       s:p.red,       s:p.none)
call s:hi('diffChanged',       s:p.blue,      s:p.none)
call s:hi('diffOldFile',       s:p.red,       s:p.none)
call s:hi('diffNewFile',       s:p.green,     s:p.none)
call s:hi('diffFile',          s:p.fg_bright, s:p.none, 'bold')
call s:hi('diffLine',          s:p.cyan,      s:p.none)
call s:hi('diffIndexLine',     s:p.magenta,   s:p.none)
call s:hi('gitcommitSummary',  s:p.fg_bright, s:p.none)
call s:hi('gitcommitOverflow', s:p.red,       s:p.none)

" Ruby, Python, Mail, XML, HTML & Markdown
call s:hi('rubyTodo',                  s:p.red,            s:p.none, 'bold')
call s:hi('rubyClass',                 s:p.orange,         s:p.none)
call s:hi('rubyConstant',              s:p.red,            s:p.none)
call s:hi('rubyInterpolation',         s:p.fg_bright,      s:p.none)
call s:hi('rubyInterpolationDelimiter', s:p.special,       s:p.none)
call s:hi('rubyBlockParameter',        s:p.bright_magenta, s:p.none)
call s:hi('rubyPseudoVariable',        s:p.bright_yellow,  s:p.none)
call s:hi('rubyStringDelimiter',       s:p.green,          s:p.none)
call s:hi('rubyInstanceVariable',      s:p.bright_magenta, s:p.none)
call s:hi('rubyPredefinedConstant',    s:p.red,            s:p.none)
call s:hi('rubyLocalVariableOrMethod', s:p.bright_magenta, s:p.none)
call s:hi('rubySymbol',                s:p.blue,           s:p.none)

call s:hi('pythonExceptions',          s:p.bright_red,     s:p.none)
call s:hi('pythonDoctest',             s:p.magenta,        s:p.none)
call s:hi('pythonDoctestValue',        s:p.bright_green,   s:p.none)

call s:hi('mailEmail',                 s:p.green,          s:p.none, 'italic')
call s:hi('mailHeaderKey',             s:p.bright_yellow,  s:p.none)
hi! link mailSubject mailHeaderKey

call s:hi('xmlTag',                    s:p.accent,         s:p.none)
call s:hi('xmlTagName',                s:p.accent,         s:p.none)
call s:hi('xmlEndTag',                 s:p.accent,         s:p.none)
hi! link htmlTag xmlTag
hi! link htmlTagName xmlTagName
hi! link htmlEndTag xmlEndTag

call s:hi('htmlH1',                    s:p.accent,         s:p.none, 'bold')
call s:hi('htmlH2',                    s:p.bright_yellow,  s:p.none, 'bold')
call s:hi('htmlH3',                    s:p.blue,           s:p.none, 'bold')
call s:hi('htmlH4',                    s:p.cyan,           s:p.none, 'bold')
call s:hi('htmlH5',                    s:p.magenta,        s:p.none, 'bold')
call s:hi('htmlH6',                    s:p.green,          s:p.none, 'bold')
call s:hi('markdownH1',                s:p.accent,         s:p.none, 'bold')
call s:hi('markdownH2',                s:p.bright_yellow,  s:p.none, 'bold')
call s:hi('markdownH3',                s:p.blue,           s:p.none, 'bold')
call s:hi('markdownH4',                s:p.cyan,           s:p.none, 'bold')
call s:hi('markdownH5',                s:p.magenta,        s:p.none, 'bold')
call s:hi('markdownH6',                s:p.green,          s:p.none, 'bold')
call s:hi('markdownHeadingDelimiter',  s:p.brown,          s:p.none, 'bold')
call s:hi('markdownCode',              s:p.green,          s:p.none)
call s:hi('markdownCodeBlock',         s:p.green,          s:p.none)
call s:hi('markdownLinkText',          s:p.blue,           s:p.none)
call s:hi('markdownUrl',               s:p.cyan,           s:p.none, 'underline')
call s:hi('markdownBlockquote',        s:p.muted,          s:p.none, 'italic')

call s:hi('checkbox',                  s:p.fg_dark,        s:p.none)
call s:hi('checkboxDone',              s:p.green,          s:p.none, 'bold')
call s:hi('checkboxNotDone',           s:p.bright_blue,    s:p.none, 'bold')

" ---------------------------------------------------------------------------
" Classic Vim Plugins (GitGutter, Signify, ALE, CoC, NERDTree)
" ---------------------------------------------------------------------------
call s:hi('GitGutterAdd',             s:p.green,   s:bg)
call s:hi('GitGutterChange',          s:p.blue,    s:bg)
call s:hi('GitGutterDelete',          s:p.red,     s:bg)
call s:hi('GitGutterChangeDelete',    s:p.orange,  s:bg)
call s:hi('SignifySignAdd',           s:p.green,   s:bg)
call s:hi('SignifySignChange',        s:p.blue,    s:bg)
call s:hi('SignifySignDelete',        s:p.red,     s:bg)

call s:hi('ALEErrorSign',             s:p.red,     s:bg)
call s:hi('ALEWarningSign',           s:p.yellow,  s:bg)
call s:hi('ALEInfoSign',              s:p.blue,    s:bg)
call s:hi('ALEError',                 s:p.none,    s:p.none, 'undercurl', s:p.red)
call s:hi('ALEWarning',               s:p.none,    s:p.none, 'undercurl', s:p.yellow)
call s:hi('ALEInfo',                  s:p.none,    s:p.none, 'undercurl', s:p.blue)

call s:hi('CocErrorSign',             s:p.red,     s:bg)
call s:hi('CocWarningSign',           s:p.yellow,  s:bg)
call s:hi('CocInfoSign',              s:p.blue,    s:bg)
call s:hi('CocHintSign',              s:p.bright_green, s:bg)
call s:hi('CocErrorHighlight',        s:p.none,    s:p.none, 'undercurl', s:p.red)
call s:hi('CocWarningHighlight',      s:p.none,    s:p.none, 'undercurl', s:p.yellow)
call s:hi('CocInfoHighlight',         s:p.none,    s:p.none, 'undercurl', s:p.blue)
call s:hi('CocHintHighlight',         s:p.none,    s:p.none, 'undercurl', s:p.bright_green)
call s:hi('CocFloating',              s:p.fg,      s:p.bg_dark)

call s:hi('NERDTreeDir',              s:p.green,   s:p.none)
call s:hi('NERDTreeDirSlash',         s:p.fg_dark, s:p.none)
call s:hi('NERDTreeOpenable',         s:p.accent,  s:p.none)
call s:hi('NERDTreeClosable',         s:p.accent,  s:p.none)
call s:hi('NERDTreeFile',             s:p.fg,      s:p.none)
call s:hi('NERDTreeExecFile',         s:p.bright_green, s:p.none)
call s:hi('NERDTreeCWD',              s:p.accent,  s:p.none, 'bold')

" ---------------------------------------------------------------------------
" Terminal ANSI Colors (Vim 8 / 9)
" ---------------------------------------------------------------------------
if s:terminal_colors && has('terminal')
  let g:terminal_ansi_colors = [
        \ s:p.bg_light[0],
        \ s:p.red[0],
        \ s:p.green[0],
        \ s:p.yellow[0],
        \ s:p.blue[0],
        \ s:p.magenta[0],
        \ s:p.cyan[0],
        \ s:p.fg[0],
        \ s:p.gutter[0],
        \ s:p.bright_red[0],
        \ s:p.bright_green[0],
        \ s:p.bright_yellow[0],
        \ s:p.bright_blue[0],
        \ s:p.bright_magenta[0],
        \ s:p.bright_cyan[0],
        \ s:p.fg_bright[0],
        \ ]
endif

delfunction s:hi
unlet s:p s:bg s:bg_nc s:bg_statusline s:bg_statusnc s:comment_style s:keyword_style
unlet s:transparent s:dim_inactive s:italic_comments s:italic_keywords s:terminal_colors

let &cpo = s:save_cpo
unlet s:save_cpo
