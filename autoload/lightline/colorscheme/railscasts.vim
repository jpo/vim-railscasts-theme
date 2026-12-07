" Railscasts colorscheme for lightline.vim
" Palette strictly matched to lua/railscasts/palette.lua

let s:save_cpo = &cpo
set cpo&vim

let s:bg_dark   = ['#0D0D0D', '232']
let s:bg_darker = ['#080808', '232']
let s:bg_light  = ['#1C1C1C', '234']
let s:fg        = ['#E4E4E4', '254']
let s:fg_light  = ['#D0D0D0', '252']
let s:fg_bright = ['#FFFFFF', '231']
let s:fg_dark   = ['#A8A8A8', '248']
let s:accent    = ['#FFC66D', '221']
let s:green     = ['#87AF5F', '107']
let s:magenta   = ['#B6B3EB', '146']
let s:red       = ['#DF5F5F', '167']
let s:orange    = ['#CC7833', '173']
let s:cyan      = ['#5FAFAF', '73']
let s:yellow    = ['#FFC66D', '221']

function! s:pair(fg, bg, ...) abort
  if a:0 >= 1
    return [a:fg[0], a:bg[0], a:fg[1], a:bg[1], a:1]
  endif
  return [a:fg[0], a:bg[0], a:fg[1], a:bg[1]]
endfunction

let s:p = {
      \ 'normal':   {},
      \ 'insert':   {},
      \ 'replace':  {},
      \ 'visual':   {},
      \ 'command':  {},
      \ 'terminal': {},
      \ 'inactive': {},
      \ 'tabline':  {},
      \ }

let s:p.normal.left     = [s:pair(s:bg_darker, s:accent, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.normal.middle   = [s:pair(s:fg_light, s:bg_dark)]
let s:p.normal.right    = [s:pair(s:bg_darker, s:accent, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.normal.error    = [s:pair(s:bg_darker, s:red, 'bold')]
let s:p.normal.warning  = [s:pair(s:bg_darker, s:yellow, 'bold')]

let s:p.insert.left     = [s:pair(s:bg_darker, s:green, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.insert.middle   = s:p.normal.middle
let s:p.insert.right    = [s:pair(s:bg_darker, s:green, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.visual.left     = [s:pair(s:bg_darker, s:magenta, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.visual.middle   = s:p.normal.middle
let s:p.visual.right    = [s:pair(s:bg_darker, s:magenta, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.replace.left    = [s:pair(s:bg_darker, s:red, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.replace.middle  = s:p.normal.middle
let s:p.replace.right   = [s:pair(s:bg_darker, s:red, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.command.left    = [s:pair(s:bg_darker, s:orange, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.command.middle  = s:p.normal.middle
let s:p.command.right   = [s:pair(s:bg_darker, s:orange, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.terminal.left   = [s:pair(s:bg_darker, s:cyan, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.terminal.middle = s:p.normal.middle
let s:p.terminal.right  = [s:pair(s:bg_darker, s:cyan, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.inactive.left   = [s:pair(s:fg_dark, s:bg_darker), s:pair(s:fg_dark, s:bg_darker)]
let s:p.inactive.middle = [s:pair(s:fg_dark, s:bg_darker)]
let s:p.inactive.right  = [s:pair(s:fg_dark, s:bg_darker), s:pair(s:fg_dark, s:bg_darker)]

let s:p.tabline.left    = [s:pair(s:fg_dark, s:bg_darker)]
let s:p.tabline.tabsel  = [s:pair(s:fg_bright, s:bg_light, 'bold')]
let s:p.tabline.middle  = [s:pair(s:fg_dark, s:bg_darker)]
let s:p.tabline.right   = [s:pair(s:bg_darker, s:accent, 'bold')]

let g:lightline#colorscheme#railscasts#palette = s:p

delfunction s:pair
unlet s:p s:bg_dark s:bg_darker s:bg_light s:fg s:fg_light s:fg_bright s:fg_dark
unlet s:accent s:green s:magenta s:red s:orange s:cyan s:yellow

let &cpo = s:save_cpo
unlet s:save_cpo
