" Vim filetype plugin
" Language: Koja
" Maintainer: Henry Popp

if exists("b:did_ftplugin")
  finish
endif
let b:did_ftplugin = 1

setlocal expandtab
setlocal tabstop=2
setlocal shiftwidth=2
setlocal softtabstop=2
setlocal commentstring=#\ %s
setlocal comments=:#
setlocal suffixesadd=.koja,.kojs

compiler koja

" Enable matchit support to jump between block delimiters with %.
if !exists("loaded_matchit")
  silent! packadd matchit
endif
if exists("loaded_matchit")
  " The same `end` keyword closes every block opener, so all openers must share
  " one match group. matchit only counts nesting within a single group. Separate
  " groups per opener made `%` stop at the first `end` instead of the matching
  " one. Exclude `when` because it is an inline match-arm guard
  " (`x when cond ->`), not a block keyword. Include `rescue` because its
  " handler closes with `end`.
  let b:match_words =
        \ '\<\%(def\|fn\|test\|struct\|enum\|builtin\|impl\|extend\|protocol\|if\|match\|cond\|for\|loop\|while\|receive\|rescue\)\>'
        \ . ':\<\%(else\|after\)\>'
        \ . ':\<end\>'
  let b:match_skip = 's:comment\|string'
endif

let b:undo_ftplugin = "setlocal expandtab< tabstop< shiftwidth< softtabstop<"
      \ . " commentstring< comments< suffixesadd<"
      \ . " | unlet! b:match_words b:match_skip"
