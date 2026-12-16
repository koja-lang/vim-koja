" Vim syntax file
" Language: Koja
" Maintainer: Henry Popp

if exists("b:current_syntax")
  finish
endif

" --- Syntax sync ------------------------------------------------------------
" Default sync guesses from a line above the viewport. Long triple-quoted
" docstrings confuse that guess during jumps (G, tags, large scrolls), so
" highlighting breaks until a redraw. Syncing from buffer start works well for
" typical .koja files. For huge files, set `syn sync minlines=300` or higher.
syn sync fromstart

" --- Keywords ---------------------------------------------------------------

syn keyword kojaKeyword     after alias as break builtin const end extend fn for impl
syn keyword kojaEnumKw      enum nextgroup=kojaEnumHeader skipwhite
syn keyword kojaKeyword     in priv protocol receive return spawn struct type
syn keyword kojaConditional cond else if match when
syn keyword kojaRepeat      for loop while
syn keyword kojaOperatorKw  and not or
syn keyword kojaBoolean     false true
syn match kojaErrorChannel  /\<\%(try\|fail\|rescue\)\>[?!]\@!/
syn match kojaTestKw        /\<\%(test\|assert\)\>[?!]\@!/
syn keyword kojaSelf        self
syn keyword kojaBinaryMod   signed unsigned big little byte

" --- Annotations ------------------------------------------------------------

syn match kojaAnnotation    /@\w\+/

" --- Types (PascalCase identifiers) -----------------------------------------

syn keyword kojaPrimitiveType Binary Bits Bool Float Float32 Float64 Int Int8 Int16 Int32 Int64 String UInt8 UInt16 UInt32 UInt64
syn match kojaType          /\<[A-Z][A-Za-z0-9_]*\>/

" --- Constants (ALL_CAPS identifiers) ---------------------------------------

syn match kojaModuleConst   /\<[A-Z][A-Z0-9_]\{1,}\>/

" --- Numbers ----------------------------------------------------------------

syn match kojaNumber        /\<\d[0-9_]*\>/
syn match kojaNumber        /\<\d[0-9_]*\.\d[0-9_]*\>/
syn match kojaNumber        /\<0x[0-9a-fA-F_]\+\>/
syn match kojaNumber        /\<0b[01_]\+\>/

" --- Strings ----------------------------------------------------------------

" Vim does not support `priority=` on `syn region` (E475). Keyword and region
" priority is fixed so keywords always beat regions (see `syn-priority` in Vim
" help). Suppressing keywords inside triple-quoted strings requires contained
" keywords or another approach.
syn region kojaString       start=/"/ skip=/\\"/ end=/"/ contains=kojaInterpolation,kojaEscape oneline
syn region kojaMultiString  start=/"""/ end=/"""/ contains=kojaInterpolation,kojaEscape
syn match  kojaEscape       /\\[nrt\\"#]/ contained
syn region kojaInterpolation matchgroup=kojaInterpDelim start=/#{/ end=/}/ contained contains=TOP

" --- Functions --------------------------------------------------------------

syn match kojaFunctionRef    /&[A-Za-z_][A-Za-z0-9_.]*\/\d\+/

" --- Package qualifiers -----------------------------------------------------
" Packages use PascalCase (`Net`, `HTTP`, `JSON`, `Crypto`, `Global`) and only
" appear as the head of a dotted path, such as `Net.TCPSocket`,
" `HTTP.Headers.new()`, or `alias JSON.Encoder as JSONEncoder`. Match a
" PascalCase identifier before `.PascalCase` and exclude the dot with `\ze`.

syn match kojaModuleQualifier /\<[A-Z][A-Za-z0-9_]*\ze\.[A-Z]/

" `alias Pkg.func` and `alias Pkg.CONST` have no PascalCase after the dot.
" The lookbehind, not \zs, starts the match on the head so it beats the
" ALL_CAPS constant rule for `alias JSON.decode`.
syn match kojaModuleQualifier /\%(\<alias\s\+\)\@<=[A-Z][A-Za-z0-9_]*\ze\.\%(\l\|[A-Z][A-Z0-9_]\+\>\)/

" --- ALL_CAPS type names, struct literals, and qualified variants -----------
" Defined after `kojaModuleConst` so ALL_CAPS types and variants beat the
" generic constant rule while bare constants stay highlighted as constants.

syn match kojaType          /\%(\<\%(struct\|enum\|protocol\|builtin\|type\|extend\|impl\|for\)\s\+\)\@<=[A-Z][A-Za-z0-9_]*\>\ze\%(\.[A-Z]\)\@!/
syn match kojaType          /\<[A-Z][A-Za-z0-9_]*\ze{/
syn match kojaType          /\.\@<=[A-Z][A-Za-z0-9_]*\>\ze\%(\.[A-Z]\)\@!/
syn match kojaModuleConst   /\%(\<const\s\+\%([A-Z][A-Za-z0-9_]*\.\)*\)\@<=[A-Z][A-Z0-9_]\{1,}\>\ze\%(\.[A-Z]\)\@!/

" Highlight ALL_CAPS enum variant declarations (such as `HTTP1_0`) as types
" inside the leading variant list of an `enum` block.
syn match  kojaEnumHeader   /.\+$/ contained contains=kojaType,kojaModuleQualifier,kojaPrimitiveType,kojaOperator,kojaComment nextgroup=kojaEnumVariants skipnl
syn region kojaEnumVariants transparent contained start=/^\ze\s*\%(@\|\<\%(end\|fn\|priv\|const\|test\|struct\|enum\|protocol\)\>\)\@!/ end=/^\s*\%(@\|\<\%(end\|fn\|priv\|const\|test\|struct\|enum\|protocol\)\>\)/me=s-1 contains=TOP
syn match  kojaEnumVariant  /\%(^\s*\)\@<=[A-Z][A-Za-z0-9_]*\>\ze\s*\%($\|[#({]\)/ contained containedin=kojaEnumVariants

" --- Typed assignments ------------------------------------------------------
" Require a real type head (a PascalCase type name or `fn`) after the colon so
" prose pairs in docstrings do not match. The match ends at the colon so the
" type keeps its own highlight.

syn match kojaTypeSep         /:/ contained
syn match kojaTypedAssign     /\<[a-z_]\w*?\=:\ze\s*\%([A-Z]\|fn\>\)/ contains=kojaTypeSep

" --- Operators --------------------------------------------------------------

syn match kojaOperator      /->/
syn match kojaOperator      /<</
syn match kojaOperator      />>/
syn match kojaOperator      /<>/
syn match kojaOperator      /::/
syn match kojaOperator      /|/
syn match kojaOperator      /[+\-*/%]=/
syn match kojaOperator      /[!=]=\|[<>]=/
syn match kojaOperator      /\s\zs!\ze\s/

" The ternary `?` and `:` stand alone. A `?` that touches a name is part of
" the name.
syn match kojaOperator      /\S\@1<![?:]\S\@!/

" --- Comments ---------------------------------------------------------------

syn match kojaComment       /#.*$/ contains=kojaTodo
syn keyword kojaTodo        TODO FIXME XXX NOTE HACK contained

" --- Highlight links --------------------------------------------------------

hi def link kojaKeyword       Keyword
hi def link kojaEnumKw        Keyword
hi def link kojaConditional   Conditional
hi def link kojaRepeat        Repeat
hi def link kojaOperatorKw    Keyword
hi def link kojaErrorChannel  Keyword
hi def link kojaTestKw        Keyword
hi def link kojaBoolean       Boolean
hi def link kojaSelf          Constant
hi def link kojaBinaryMod     Number
hi def link kojaPrimitiveType  Type
hi def link kojaType          Type
hi def link kojaEnumVariant   Type
hi def link kojaModuleConst   Constant
hi def link kojaNumber        Number
hi def link kojaString        String
hi def link kojaMultiString   String
hi def link kojaEscape        SpecialChar
hi def link kojaInterpolation Normal
hi def link kojaInterpDelim   Special
hi def link kojaFunctionRef   Function
hi def link kojaModuleQualifier Include
hi def link kojaOperator      Operator
hi def link kojaTypeSep       Operator
hi def link kojaAnnotation    PreProc
hi def link kojaComment       Comment
hi def link kojaTodo          Todo

let b:current_syntax = "koja"
