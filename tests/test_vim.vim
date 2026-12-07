" Headless Vim verification test suite for railscasts

let s:errors = []

function! s:assert_eq(actual, expected, msg) abort
  if a:actual !=# a:expected
    call add(s:errors, printf('%s: expected %s, got %s', a:msg, string(a:expected), string(a:actual)))
  endif
endfunction

function! s:hl_attr(group, attr, mode) abort
  let l:id = synIDtrans(hlID(a:group))
  return synIDattr(l:id, a:attr, a:mode)
endfunction

set termguicolors
colorscheme railscasts

" 1. Basic metadata
call s:assert_eq(g:colors_name, 'railscasts', 'g:colors_name')
call s:assert_eq(&background, 'dark', 'background')

" 2. Core UI & syntax highlight groups (GUI + cterm)
call s:assert_eq(toupper(s:hl_attr('Normal', 'fg', 'gui')), '#E4E4E4', 'Normal guifg')
call s:assert_eq(toupper(s:hl_attr('Normal', 'bg', 'gui')), '#121212', 'Normal guibg')
call s:assert_eq(s:hl_attr('Normal', 'fg', 'cterm'), '254', 'Normal ctermfg')
call s:assert_eq(s:hl_attr('Normal', 'bg', 'cterm'), '233', 'Normal ctermbg')

call s:assert_eq(toupper(s:hl_attr('Comment', 'fg', 'gui')), '#AF875F', 'Comment guifg')
call s:assert_eq(s:hl_attr('Comment', 'italic', 'gui'), '1', 'Comment italic default')
call s:assert_eq(toupper(s:hl_attr('String', 'fg', 'gui')), '#87AF5F', 'String guifg')
call s:assert_eq(toupper(s:hl_attr('Function', 'fg', 'gui')), '#FFC66D', 'Function guifg')
call s:assert_eq(toupper(s:hl_attr('Keyword', 'fg', 'gui')), '#CC7833', 'Keyword guifg')
call s:assert_eq(s:hl_attr('Keyword', 'italic', 'gui'), '', 'Keyword italic default')
call s:assert_eq(toupper(s:hl_attr('Type', 'fg', 'gui')), '#DF5F5F', 'Type guifg')
call s:assert_eq(toupper(s:hl_attr('Constant', 'fg', 'gui')), '#6D9CBE', 'Constant guifg')
call s:assert_eq(toupper(s:hl_attr('Visual', 'bg', 'gui')), '#5F5F87', 'Visual guibg')
call s:assert_eq(toupper(s:hl_attr('CursorLine', 'bg', 'gui')), '#1C1C1C', 'CursorLine guibg')
call s:assert_eq(toupper(s:hl_attr('PmenuSel', 'bg', 'gui')), '#5F5F87', 'PmenuSel guibg')
call s:assert_eq(toupper(s:hl_attr('DiffAdd', 'bg', 'gui')), '#252B1E', 'DiffAdd guibg')
call s:assert_eq(toupper(s:hl_attr('Todo', 'bg', 'gui')), '#FFC66D', 'Todo guibg')

" 3. Terminal ANSI colors
call s:assert_eq(len(g:terminal_ansi_colors), 16, 'terminal_ansi_colors length')
call s:assert_eq(g:terminal_ansi_colors[0], '#1C1C1C', 'ansi[0]')
call s:assert_eq(g:terminal_ansi_colors[1], '#DF5F5F', 'ansi[1]')
call s:assert_eq(g:terminal_ansi_colors[3], '#FFC66D', 'ansi[3]')
call s:assert_eq(g:terminal_ansi_colors[7], '#E4E4E4', 'ansi[7]')
call s:assert_eq(g:terminal_ansi_colors[15], '#FFFFFF', 'ansi[15]')

" 4. User option globals
let g:railscasts_transparent = 1
let g:railscasts_italic_comments = 0
let g:railscasts_italic_keywords = 1
colorscheme railscasts
call s:assert_eq(s:hl_attr('Normal', 'bg', 'gui'), '', 'Normal guibg transparent')
call s:assert_eq(s:hl_attr('Comment', 'italic', 'gui'), '', 'Comment italic disabled')
call s:assert_eq(s:hl_attr('Keyword', 'italic', 'gui'), '1', 'Keyword italic enabled')

let g:railscasts_transparent = 0
let g:railscasts_dim_inactive = 1
colorscheme railscasts
call s:assert_eq(toupper(s:hl_attr('NormalNC', 'bg', 'gui')), '#0D0D0D', 'NormalNC guibg dim_inactive')

" 5. Lightline colorscheme autoload
runtime autoload/lightline/colorscheme/railscasts.vim
call s:assert_eq(exists('g:lightline#colorscheme#railscasts#palette'), 1, 'lightline palette exists')
for s:mode in ['normal', 'insert', 'visual', 'replace', 'command', 'terminal', 'inactive', 'tabline']
  call s:assert_eq(has_key(g:lightline#colorscheme#railscasts#palette, s:mode), 1, 'lightline mode ' . s:mode)
endfor
call s:assert_eq(g:lightline#colorscheme#railscasts#palette.normal.left[0][1], '#FFC66D', 'lightline normal accent bg')

if !empty(s:errors)
  for s:err in s:errors
    verbose echom 'FAIL: ' . s:err
  endfor
  cquit!
endif

verbose echom 'ALL VIM TESTS PASSED'
qall!
