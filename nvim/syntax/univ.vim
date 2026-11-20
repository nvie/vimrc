" Syntax highlighting for Univ (see LANG.md).
"
" Units are recognized by position, never by name, because every unit comes from
" a `measure` declaration. Whether a name is actually known is only something the
" engine can tell.

if exists('b:current_syntax')
  finish
endif

scriptencoding utf-8

" Any other name is a variable, so this comes first and everything below overrides it.
syntax match univVariable /\v<\h\w*/

" Reserved words. `in` is handled separately, since it can also be an inch.
syntax keyword univKeyword measure prefer where as check why
syntax keyword univBoolean true false
syntax keyword univUnitless unitless

" Calls. Only built-in functions get a colour, and a bare name on a line of its own
" is a call too (LANG.md §4).
syntax match univCall /\v<\h\w*\ze\(/
syntax match univBuiltin /\v<%(sin|cos|tan|asin|acos|atan|atan2|sinh|cosh|tanh|asinh|acosh|atanh|exp|ln|log|log2|log10|pow|sqrt|cbrt|abs|round|floor|ceil|trunc|sign|min|max|mean|avg|clamp|hypot|mod|approx)\ze\(/
syntax match univBuiltin /\v^\s*\zs%(sin|cos|tan|asin|acos|atan|atan2|sinh|cosh|tanh|asinh|acosh|atanh|exp|ln|log|log2|log10|pow|sqrt|cbrt|abs|round|floor|ceil|trunc|sign|min|max|mean|avg|clamp|hypot|mod|approx)\ze\s*%(#|$)/

" Numbers and constants
syntax match univNumber /\v<\d[0-9_]*%(\.\d+)?%([eE][+-]?\d+)?\%?/
syntax match univNumber /\v[πℯ√][⁰¹²³⁴⁵⁶⁷⁸⁹⁻]*/
syntax match univNumber /\v[⁰¹²³⁴⁵⁶⁷⁸⁹⁻]+/
syntax match univNumber /\v<%(pi|e)>\ze\s+%(in>|where>|as>)@![a-zA-Z°µμΩ€$]/

" A unit follows a number, and whitespace ends it (LANG.md §3).
syntax match univUnit /\v%(<\d[0-9_]*%(\.\d+)?%([eE][+-]?\d+)?\%?\s*|[πℯ][⁰¹²³⁴⁵⁶⁷⁸⁹⁻]*\s*|<%(pi|e)>\s+)@<=%(%(in>|where>|as>)@!)%(\([^() ]*\)|[a-zA-Z°µμΩ€$]+%(%(\^|\*\*)-?\d+|[⁰¹²³⁴⁵⁶⁷⁸⁹⁻]+)?)%([*·\/]%(\([^() ]*\)|[a-zA-Z°µμΩ€$]+%(%(\^|\*\*)-?\d+|[⁰¹²³⁴⁵⁶⁷⁸⁹⁻]+)?))*/

" A function being defined. A variable being assigned is just a variable.
syntax match univAssigned /\v^\s*\zs\h\w*\ze\(.*\)\s*(:[^=]*)?\=([^=]|$)/

" After `:` and `in`, the position says that a unit or quantity follows.
syntax match univDeclared /:/
" A capitalized name of 3 or more letters is a quantity, unlike units such as `Pa`.
syntax match univQuantity /\v<[A-Z][a-z]{2,}>/ contained
syntax match univTarget /\v(:\s*)@<=(\([^)]*\)|[^=,)#(])+/ contains=univQuantity

" `in` is the keyword only as a separate word with something after it (LANG.md §3).
syntax match univKeyword /\v(\s)@<=in(\s+[^ \t#])@=/
syntax match univComma /,/ contained
syntax match univTarget /\v(\sin\s+)@<=%(%(\s%(in|where)\s)@!%(\([^()]*\)|\^-|[^()+\-=<>!,#]))+/ contains=univQuantity
syntax match univTarget /\v(^\s*measure\s+\h\w*\s+in\s+)@<=[^#]{-1,}\ze\s*(\swhere\s|#|$)/ contains=univComma

syntax match univTarget /\v(^\s*prefer\s+)@<=[^#]{-1,}\ze\s*(#|$)/ contains=univComma

" The quantity in a `measure` line, and everything after `as`
syntax match univQuantity /\v(^\s*measure\s+)@<=\h\w*/
syntax match univQuantity /\v(^\s*measure\s+\h\w*\s+as\s+)@<=[^#]{-1,}\ze\s*(#|$)/

syntax match univSeparator /^---\s*$/
syntax match univComment /#.*$/

highlight default link univComment Comment
highlight default link univKeyword Keyword
highlight default link univBoolean Boolean
highlight default link univSeparator Comment
highlight default link univDeclared Comment
highlight default link univTarget univUnit
highlight default link univUnitless univUnit
highlight default univAssigned ctermfg=176 guifg=#c594c5
highlight default univNumber ctermfg=209 guifg=#f99157
highlight default univQuantity ctermfg=114 guifg=#99c794
highlight default univUnit ctermfg=137 guifg=#a76946
highlight default univVariable ctermfg=68 guifg=#6699cc
highlight default univBuiltin ctermfg=221 guifg=#fac863

let b:current_syntax = 'univ'
