"
" Personal preference .vimrc file
" Maintained by Vincent Driessen <me@nvie.com>
"

" Plugins ---------------------------------------------------------------- {{{

call plug#begin('~/.config/nvim/plugged')

Plug 'hrsh7th/nvim-cmp'
" Plug 'neovim/nvim-lspconfig'
Plug 'AndrewRadev/splitjoin.vim'
Plug 'AndrewRadev/switch.vim'
Plug 'ElmCast/elm-vim'
Plug 'FooSoft/vim-argwrap'
Plug 'Lokaltog/vim-powerline'
Plug 'MaxMEllon/vim-jsx-pretty'
Plug 'airblade/vim-gitgutter'
Plug 'alunny/pegjs-vim'
Plug 'bling/vim-bufferline'
Plug 'dag/vim-fish'
Plug 'jparise/vim-graphql'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'mileszs/ack.vim'
Plug 'neomake/neomake'
Plug 'nvie/vim-align'
Plug 'nvie/vim-nox'
Plug 'nvie/vim-ast-generator'
Plug 'nfischer/vim-ohm'
Plug 'nvie/vim-oceanic-next'
Plug 'nvie/vim-rule-of-law'
Plug 'pangloss/vim-javascript'
Plug 'sbdchd/neoformat'
Plug 'preservim/nerdtree'
Plug 'scy/vim-mkdir-on-write'
Plug 'terryma/vim-expand-region'
Plug 'tpope/vim-abolish'
" No longer needed, since it's available by default in Neovim 0.10
" Plug 'tpope/vim-commentary'
Plug 'tpope/vim-eunuch'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-git'
Plug 'tpope/vim-markdown'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-rhubarb'
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-unimpaired'
Plug 'jremmen/vim-ripgrep'
Plug 'tsl0922/vim-nginx'
Plug 'vim-scripts/YankRing.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jxnblk/vim-mdx-js'
Plug 'terrastruct/d2-vim'
Plug 'prisma/vim-prisma'
Plug 'keith/swift.vim'
Plug 'wsdjeg/vim-fetch'  " opens 'src/index.ts:13:4' and jumps to L13
" Plug 'evanleck/vim-svelte'

Plug 'othree/html5.vim'
Plug 'pangloss/vim-javascript'

" This will make Vim recompute folds based on syntax waaay less often, making
" super slow neoformat saves a thing of the past. See
" https://github.com/sbdchd/neoformat/issues/340
Plug 'Konfekt/FastFold'

Plug 'github/copilot.vim'

" Write a Sigma when pressing Option+w
inoremap <m-w> Σ

" Cycle through Copilot suggestions
" imap ‹c-m-[> ‹Plug>(copilot-previous)
" imap <c-m-]> <Plug>(copilot-next)

" Quick enable/disable Copilot
function! ToggleCopilot()
  " FYI https://github.com/github/copilot.vim/blob/release/autoload/copilot.vim

  if copilot#Enabled()
      Copilot disable
  else
      Copilot enable
  endif

  echo "copilot is: " . (g:copilot_enabled ? "on" : "off")
  Copilot status " visual confirmation - precise about global vs buffer local too
endfunction

" Quickly toggle Copilot on/off with Ctrl+.
inoremap <c-.> <esc>:call ToggleCopilot()<cr>a
nnoremap <c-.> :call ToggleCopilot()<CR>

" Recompute folds on every save
let g:fastfold_savehook = 1
" Manually recompute folds upon request
nmap zuz <Plug>(FastFoldUpdate)

" Global extension names to install when they aren't installed
let g:coc_global_extensions = ['coc-tsserver']
let g:coc_user_config = {}
let g:coc_user_config['typescript.suggestionActions.enabled'] = v:false
" let g:coc_user_config['tsserver.useLocalTsdk'] = v:true
" let g:coc_user_config['tsserver.tsdk'] = '/path/to/node_modules/typescript/lib'
" let g:coc_user_config['typescript.showUnused'] = v:false
" let g:coc_user_config['typescript.showDeprecated'] = v:false

" Remap keys for applying codeAction to the current line.
" xmap <leader>a  <Plug>(coc-codeaction-selected)
" nmap <leader>a  <Plug>(coc-codeaction-selected)

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~ '\s'
endfunction

" Insert <tab> when previous text is space, refresh completion if not.
inoremap <silent><expr> <TAB>
  \ coc#pum#visible() ? coc#pum#next(1):
  \ CheckBackspace() ? "\<Tab>" :
  \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Use <ctrl+space> to trigger completion
if has('nvim')
  inoremap <silent><expr> <c-space> coc#refresh()
else
  inoremap <silent><expr> <c-@> coc#refresh()
endif

" Use <cr> to confirm completion
inoremap <expr> <cr> coc#pum#visible() ? coc#_select_confirm() : "\<CR>"

" Remap keys for applying codeAction to the current buffer.
nmap <silent> ga <Plug>(coc-codeaction)

" Apply AutoFix to problem on the current line.
" nmap <leader>q <Plug>(coc-fix-current)
" Apply AutoFix to problem on the current line.

 " Use `[g` and `]g` to navigate diagnostics
" Use `:CocDiagnostics` to get all diagnostics of current buffer in location
" list.
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gR <Plug>(coc-references)

" Use K to show documentation in preview window.
nnoremap <silent> K :call <SID>show_documentation()<CR>

function! s:show_documentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Highlight the symbol and its references when holding the cursor.
" autocmd CursorHold * silent call CocActionAsync('highlight')

" Symbol renaming (seems broken in neovim 0.8.0, perhaps try it with a later version?)
nmap <silent> gr <Plug>(coc-rename)

" To enable more of the features of rust-analyzer, such as inlay hints and more!
" Plug 'simrat39/rust-tools.nvim'

" Perhaps no longer necessary now with neovim?
" Plug 'prabirshrestha/async.vim'
" Plug 'prabirshrestha/asyncomplete-lsp.vim'
" Plug 'prabirshrestha/asyncomplete.vim'

" PYthon-related plugins
" Plug 'nvie/python-mode'
" Plug 'nvie/vim-flake8'

call plug#end()

" }}}

" Use vim settings, rather then vi settings (much better!)
" This must be first, because it changes other options as a side effect.
set nocompatible

syntax on

" Change shell
set shell=bash                  " Vim expects a POSIX-compliant shell, which Fish (my default shell) is not

" Change the mapleader from \ to ,
let mapleader=","

" Editing behaviour {{{
set showmode                    " always show what mode we're currently editing in
set nowrap                      " don't wrap lines
set tabstop=4                   " a tab is four spaces
set softtabstop=4               " when hitting <BS>, pretend like a tab is removed, even if spaces
set expandtab                   " expand tabs by default (overloadable per file type later)
set shiftwidth=4                " number of spaces to use for autoindenting
set shiftround                  " use multiple of shiftwidth when indenting with '<' and '>'
set copyindent                  " copy the previous indentation on autoindenting
set number                      " always show line numbers
set showmatch                   " set show matching parenthesis
set ignorecase                  " ignore case when searching
set smartcase                   " ignore case if search pattern is all lowercase,
                                "    case-sensitive otherwise
set scrolloff=4                 " keep 4 lines off the edges of the screen when scrolling
set virtualedit=all             " allow the cursor to go in to "invalid" places
set gdefault                    " search/replace "globally" (on a line) by default
set listchars=tab:▸\ ,trail:·,extends:#,nbsp:·

set nolist                      " don't show invisible characters by default,
                                " but it is enabled for some file types (see later)
set fileformats="unix,dos,mac"
set formatoptions+=1            " When wrapping paragraphs, don't end lines
                                "    with 1-letter words (looks stupid)


set shortmess+=I                " hide the launch screen
set clipboard=unnamed           " normal OS clipboard interaction
set autoread                    " automatically reload files changed outside of Vim

set updatetime=1000             " Speed up the updatetime so gitgutter and friends are quicker
set mouse=a

" Make the keyboard faaaaaaast
set ttyfast
set timeout timeoutlen=1000 ttimeoutlen=50

" Toggles for extra visual noise: invisible chars, and the language server's
" inlay hints (types, parameter names)
nnoremap <leader>I :set list!<cr>
nnoremap <silent> <leader>i :CocCommand document.toggleInlayHint<cr>
nnoremap <silent> <leader>, :CocCommand document.toggleInlayHint<cr>

" Toggle line numbers
nnoremap <leader>N :setlocal number!<cr>

" Thanks to Steve Losh for this liberating tip
" See http://stevelosh.com/blog/2010/09/coming-home-to-vim
nnoremap / /\v
vnoremap / /\v

" Speed up scrolling of the viewport slightly
nnoremap <C-e> 2<C-e>
nnoremap <C-y> 2<C-y>
" }}}

" Folding rules {{{
set foldenable                  " enable folding
set foldcolumn=2                " add a fold column
set foldmethod=marker           " detect triple-{ style fold markers
set foldlevelstart=99           " start out with everything unfolded
set foldopen=block,hor,insert,jump,mark,percent,quickfix,search,tag,undo
                                " which commands trigger auto-unfold
function! MyFoldText()
    let nucolwidth = &fdc + &number * &numberwidth
    let windowwidth = winwidth(0) - nucolwidth - 3
    let foldedlinecount = v:foldend - v:foldstart

    " A fold that ends on its closing bracket shows it after the ellipsis:
    " `struct Foo { … }`
    let closer = matchstr(getline(v:foldend), '^\s*\zs[})\]].*')
    let room = windowwidth - 4 - len(foldedlinecount) - (empty(closer) ? 0 : strdisplaywidth(closer) + 1)

    " The first line in the colours it has unfolded (its syntax groups), as
    " [text, highlight group] chunks; plain text in the normal text colour
    let chunks = []
    let width = 0
    let col = 1
    for char in split(getline(v:foldstart), '\zs')
        let text = char ==# "\t" ? repeat(' ', &tabstop) : char
        if width + strdisplaywidth(text) > room
            break
        endif
        let group = synIDattr(synIDtrans(synID(v:foldstart, col, 1)), 'name')
        let group = empty(group) ? 'FoldedText' : group
        if !empty(chunks) && chunks[-1][1] ==# group
            let chunks[-1][0] .= text
        else
            call add(chunks, [text, group])
        endif
        let width += strdisplaywidth(text)
        let col += len(char)
    endfor

    call add(chunks, [' …', 'Folded'])
    if !empty(closer)
        call add(chunks, [' ' . closer, 'FoldedText'])
        let width += strdisplaywidth(closer) + 1
    endif
    call add(chunks, [repeat(' ', windowwidth - width - 2 - len(foldedlinecount) - 2) . foldedlinecount . ' ', 'Folded'])
    return chunks
endfunction
set foldtext=MyFoldText()

" Folds by indent, from the line that opens a block (a declaration's header,
" followed by deeper-indented lines) up to and including its closing bracket,
" so za works on the header and a folded block reads `struct Foo { … }`.
" A blank line belongs with the deeper of the lines around it: between two
" members it stays inside their type, between two types outside.
function! IndentFoldStartingAtHeader(lnum)
    let line = getline(a:lnum)
    if line =~ '^\s*$'
        return max([indent(prevnonblank(a:lnum)), indent(nextnonblank(a:lnum))]) / shiftwidth()
    endif
    let this = indent(a:lnum) / shiftwidth()
    let next = indent(nextnonblank(a:lnum + 1)) / shiftwidth()
    if next > this
        " Opens a block (`} else {` closes one and opens the next)
        return '>' . next
    elseif line =~ '^\s*[})\]]' && indent(prevnonblank(a:lnum - 1)) / shiftwidth() > this
        " Closes the block above
        return '<' . (this + 1)
    endif
    return this
endfunction

" Mappings to easily toggle fold levels
nnoremap z0 :set foldlevel=0<cr>
nnoremap z1 :set foldlevel=1<cr>
nnoremap z2 :set foldlevel=2<cr>
nnoremap z3 :set foldlevel=3<cr>
nnoremap z4 :set foldlevel=4<cr>
nnoremap z5 :set foldlevel=5<cr>
nnoremap zz :set foldlevel=1<cr>
" }}}

" Editor layout {{{
" set termencoding=utf-8
set encoding=utf-8
set lazyredraw                  " don't update the display while executing macros
set cmdheight=2                 " use a status bar that is 2 rows high
" }}}

" Vim behaviour {{{
set hidden                      " hide buffers instead of closing them this
                                "    means that the current buffer can be put
                                "    to background without being written; and
                                "    that marks and undo history are preserved
set switchbuf=useopen           " reveal already opened files from the
                                " quickfix window instead of opening new
                                " buffers
set undolevels=1000             " use many muchos levels of undo
if v:version >= 730
    set undofile                " keep a persistent backup file
    set undodir=~/.config/nvim/.undo,~/tmp,/tmp
endif
set nobackup                    " do not keep backup files, it's 70's style cluttering
set nowritebackup               " do not write out changes via backup files
set noswapfile                  " do not write annoying intermediate swap files,
                                "    who did ever restore from swap files anyway?
set directory=~/.config/nvim/.tmp,~/tmp,/tmp
                                " store swap files in one of these directories
                                "    (in case swapfile is ever turned on)
set viminfo='20,\"80            " read/write a .viminfo file, don't store more
                                "    than 80 lines of registers
set wildmode=list:full          " show a list when pressing tab and complete
                                "    first full match
set wildignore=*.swp,*.bak,*.pyc,*.class
set title                       " change the terminal's title
set visualbell                  " don't beep
set noerrorbells                " don't beep
set showcmd                     " show (partial) command in the last line of the screen
                                "    this also shows visual selection info
set nomodeline                  " disable mode lines (security measure)
"set ttyfast                     " always use a fast terminal
set nocursorline                " don't highlight the current line (useful for quick orientation, but also slow to redraw)
set inccommand=nosplit          " live preview of substitutions with `:s`
" }}}

nnoremap <leader>l :set cursorline!<cr>  " toggle highlighting the cursor line

" Toggle the quickfix window {{{
" From Steve Losh, http://learnvimscriptthehardway.stevelosh.com/chapters/38.html
nnoremap <C-q> :call <SID>QuickfixToggle()<cr>

let g:quickfix_is_open = 0

function! s:QuickfixToggle()
    if g:quickfix_is_open
        lclose
        let g:quickfix_is_open = 0
        execute g:quickfix_return_to_window . "wincmd w"
    else
        let g:quickfix_return_to_window = winnr()
        lopen
        let g:quickfix_is_open = 1
    endif
endfunction
" }}}

" Toggle the foldcolumn {{{
nnoremap <leader>F :call FoldColumnToggle()<cr>

let g:last_fold_column_width = 4  " Pick a sane default for the foldcolumn

function! FoldColumnToggle()
    if &foldcolumn
        let g:last_fold_column_width = &foldcolumn
        setlocal foldcolumn=0
    else
        let &l:foldcolumn = g:last_fold_column_width
    endif
endfunction
" }}}

" Highlighting {{{

if (has("termguicolors"))
   set termguicolors
endif

" }}}

" Shortcut mappings {{{
" Since I never use the ; key anyway, this is a real optimization for almost
" all Vim commands, as I don't have to press the Shift key to form chords to
" enter ex mode.
nnoremap ; :
nnoremap <leader>; ;

" Avoid accidental hits of <F1> while aiming for <Esc>
noremap! <F1> <Esc>

"nnoremap <leader>Q :q<CR>    " Quickly close the current window
"nnoremap <leader>q :bd<CR>   " Quickly close the current buffer

" Use Q for formatting the current paragraph (or visual selection)
" This used to be `gq` and `gqap`, but the "w" variant is the same, but puts
" the cursor back at the original position after performing the
" transformation. See https://github.com/nvie/vimrc/issues/16
vnoremap Q gw
nnoremap Q gwap
" set breakindent on  " keep paragraph indentation when re-wrapping text

" Sort paragraphs
vnoremap <leader>s !sort -f<CR>gv
nnoremap <leader>s vip!sort -f<CR><Esc>
vnoremap <leader>u !sort -u<CR>

" make p in Visual mode replace the selected text with the yank register
vnoremap p <Esc>:let current_reg = @"<CR>gvdi<C-R>=current_reg<CR><Esc>

" Shortcut to make
nnoremap mk :make<CR>

" Swap implementations of ` and ' jump to markers
" By default, ' jumps to the marked line, ` jumps to the marked line and
" column, so swap them
nnoremap ' `
nnoremap ` '

" Use the damn hjkl keys
" noremap <up> <nop>
" noremap <down> <nop>
" noremap <left> <nop>
" noremap <right> <nop>

" Remap j and k to act as expected when used on long, wrapped, lines
nnoremap j gj
nnoremap k gk

" Easy window navigation
noremap <C-h> <C-w>h
noremap <C-j> <C-w>j
noremap <C-k> <C-w>k
noremap <C-l> <C-w>l
" nnoremap <leader>w <C-w>v<C-w>l

" Complete whole filenames/lines with a quicker shortcut key in insert mode
inoremap <C-f> <C-x><C-f>
inoremap <C-l> <C-x><C-l>

" Use ,d (or ,dd or ,dj or 20,dd) to delete a line without adding it to the
" yanked stack (also, in visual mode)
nnoremap <silent> <leader>d "_d
vnoremap <silent> <leader>d "_d
" vnoremap <silent> x "_x  TODODODOOo

" Quick yanking to the end of the line
nnoremap Y y$

" YankRing stuff
let g:yankring_history_dir = '$HOME/.config/nvim/.tmp'

" Edit the vimrc file
nnoremap <silent> <leader>ev :e $MYVIMRC<CR>
nnoremap <silent> <leader>sv :so $MYVIMRC<CR>

" Clears the search register
nnoremap <silent> <leader>/ :nohlsearch<CR>

" Pull word under cursor into LHS of a substitute (for quick search and
" replace)
nnoremap <leader>z :%s#\<<C-r>=expand("<cword>")<CR>\>#

" Keep search matches in the middle of the window and pulse the line when moving
" to them.
nnoremap n n:call PulseCursorLine()<cr>
nnoremap N N:call PulseCursorLine()<cr>

" Quickly get out of insert mode without your fingers having to leave the
" home row (either use 'jj' or 'jk')
inoremap jj <Esc>

" Quick alignment of text
" nnoremap <leader>al :left<CR>
" nnoremap <leader>ar :right<CR>
" nnoremap <leader>ac :center<CR>

" Sudo to write
cnoremap w!! w !sudo tee %:S >/dev/null

" Ctrl+W to redraw the buffer's contents
"
" For some reason unclear to me, new files opened via the quickfix window
" (for example Flow errors triggered in unopened files) don't get
" their file types detected automatically.  For these new buffers, the
" filetype= (empty).
"
" This can be fixed by running
"
"     :filetype detect
"
" In those buffers, but this is super laborious.  This just plugs that
" under my existing "refresh the screen" shortcut <c-w>.
nnoremap <C-w> :filetype detect<cr>:redraw!<cr>

" Folding
nnoremap <Space> za
vnoremap <Space> za

" Strip all trailing whitespace from a file, using ,W
nnoremap <leader>W :%s/\s\+$//<CR>:let @/=''<CR>

" Creating folds for tags in HTML
"nnoremap <leader>ft Vatzf

" Reselect text that was just pasted with ,v
nnoremap <leader>v V`]
" }}}

" NERDTree settings {{{
nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <leader>m :NERDTreeClose<CR>:NERDTreeFind<CR>
nnoremap <leader>N :NERDTreeClose<CR>

" Store the bookmarks file
let NERDTreeBookmarksFile=expand("$HOME/.config/nvim/NERDTreeBookmarks")

" Show the bookmarks table on startup
let NERDTreeShowBookmarks=1

" Show hidden files, too
let NERDTreeShowFiles=1
let NERDTreeShowHidden=1

" Quit on opening files from the tree
let NERDTreeQuitOnOpen=1

" Highlight the selected entry in the tree
let NERDTreeHighlightCursorline=1

" Use a single click to fold/unfold directories and a double click to open
" files
let NERDTreeMouseMode=2

" Don't display these kinds of files
let NERDTreeIgnore=[ '\.pyc$', '\.pyo$', '\.py\$class$', '\.obj$',
            \ '\.o$', '\.so$', '\.egg$', '^\.git$', '__pycache__', '\.DS_Store' ]

" }}}

" vim-flake8 default configuration
let g:flake8_show_in_gutter=0

" Conflict markers {{{
" highlight conflict markers
match ErrorMsg '\v^[<\|=|>]{7}([^=].+)?$'

" shortcut to jump to next conflict marker
nnoremap <silent> <leader>c /\v^[<\|=>]{7}([^=].+)?$<CR>
" }}}

" Filetype specific handling {{{
" only do this part when compiled with support for autocommands
if has("autocmd")
    augroup invisible_chars "{{{
        au!

        " Show invisible characters in all of these files
        autocmd filetype vim setlocal list
        autocmd filetype markdown,markdown.mdx setlocal list
        autocmd filetype python,rst setlocal list
        autocmd filetype ruby setlocal list
        autocmd filetype javascript,css setlocal list
    augroup end "}}}

    augroup vim_files "{{{
        au!

        " Bind <F1> to show the keyword under cursor
        " general help can still be entered manually, with :h
        autocmd filetype vim noremap <buffer> <F1> <Esc>:help <C-r><C-w><CR>
        autocmd filetype vim noremap! <buffer> <F1> <Esc>:help <C-r><C-w><CR>
    augroup end "}}}

    augroup html_files "{{{
        au!

        " This function detects, based on HTML content, whether this is a
        " Django template, or a plain HTML file, and sets filetype accordingly
        fun! s:DetectHTMLVariant()
            let n = 1
            while n < 50 && n < line("$")
                " check for django
                if getline(n) =~ '{%\s*\(extends\|load\|block\|if\|for\|include\|trans\)\>'
                    set ft=htmldjango.html
                    return
                endif
                let n = n + 1
            endwhile
            " go with html
            set ft=html
        endfun

        " Auto-tidy selection
        vnoremap <leader>x :!tidy -q -i --show-errors 0 --show-body-only 1 --wrap 0<cr><cr>

        autocmd BufNewFile,BufRead *.html,*.htm,*.j2 call s:DetectHTMLVariant()
    augroup end " }}}

    augroup python_files "{{{
        au!

        " This function detects, based on Python content, whether this is a
        " Django file, which may enabling snippet completion for it
        fun! s:DetectPythonVariant()
            let n = 1
            while n < 50 && n < line("$")
                " check for django
                if getline(n) =~ 'import\s\+\<django\>' || getline(n) =~ 'from\s\+\<django\>\s\+import'
                    set ft=python.django
                    "set syntax=python
                    return
                endif
                let n = n + 1
            endwhile
            " go with html
            set ft=python
        endfun
        autocmd BufNewFile,BufRead *.py call s:DetectPythonVariant()

        " PEP8 compliance (set 1 tab = 4 chars explicitly, even if set
        " earlier, as it is important)
        autocmd filetype python setlocal textwidth=78
        autocmd filetype python match ErrorMsg '\%>120v.\+'

        " But disable autowrapping as it is super annoying
        autocmd filetype python setlocal formatoptions-=t

        " Folding for Python (uses syntax/python.vim for fold definitions)
        "autocmd filetype python,rst setlocal nofoldenable
        "autocmd filetype python setlocal foldmethod=expr

        " Python runners
        autocmd filetype python noremap <buffer> <F5> :w<CR>:!python %:S<CR>
        autocmd filetype python inoremap <buffer> <F5> <Esc>:w<CR>:!python %:S<CR>
        autocmd filetype python noremap <buffer> <S-F5> :w<CR>:!ipython %:S<CR>
        autocmd filetype python inoremap <buffer> <S-F5> <Esc>:w<CR>:!ipython %:S<CR>

        " Automatic insertion of breakpoints
        autocmd filetype python nnoremap <buffer> <leader>bp :normal oimport pdb; pdb.set_trace()  # TODO: BREAKPOINT  # noqa<Esc>

        " Run a quick static syntax check every time we save a Python file
        " autocmd BufWritePost *.py call Flake8()

        " Defer to isort for sorting Python imports (instead of using Unix sort)
        autocmd filetype python nnoremap <leader>s mX:%!isort -<cr>`X:redraw!<cr>
    augroup end " }}}

    augroup js_files "{{{
        au!
        autocmd filetype javascript setlocal foldmethod=syntax
    augroup end " }}}

    augroup ts_files "{{{
        au!
        autocmd filetype typescript setlocal foldmethod=syntax
    augroup end " }}}

    augroup swift_files "{{{
        au!
        " swift.vim's syntax only folds comments, not { } blocks; Swift code
        " is consistently indented, so fold by indent: z0 shows a file's
        " types, z1 their members, z2 the members' bodies, and so on
        autocmd filetype swift setlocal foldmethod=expr foldexpr=IndentFoldStartingAtHeader(v:lnum)
    augroup end " }}}

    augroup supervisord_files "{{{
        au!

        autocmd BufNewFile,BufRead supervisord.conf set ft=dosini
    augroup end " }}}

    augroup markdown_files "{{{
        au!

        autocmd filetype markdown noremap <buffer> <leader>P :w<CR>:!open -a 'Marked 2' %:S<CR>
        autocmd filetype markdown.mdx noremap <buffer> <leader>P :w<CR>:!open -a 'Marked 2' %:S<CR>
        autocmd filetype markdown noremap <buffer> <leader>p :w<CR>:!viewdown %:S<CR>
        autocmd filetype markdown.mdx noremap <buffer> <leader>p :w<CR>:!viewdown %:S<CR>
    augroup end " }}}

    augroup ruby_files "{{{
        au!

    augroup end " }}}

    augroup rst_files "{{{
        au!

        " Auto-wrap text around 74 chars
        autocmd filetype rst setlocal textwidth=74
        autocmd filetype rst setlocal formatoptions+=nqt
        autocmd filetype rst match ErrorMsg '\%>74v.\+'
    augroup end " }}}

    augroup css_files "{{{
        au!

        autocmd filetype css,less setlocal foldmethod=marker foldmarker={,}
    augroup end "}}}

    augroup javascript_files "{{{
        au!

        autocmd filetype javascript setlocal expandtab
        autocmd filetype javascript setlocal listchars=trail:·,extends:#,nbsp:·
        autocmd filetype javascript setlocal foldmethod=marker foldmarker={,}

        " Enable insertion of "debugger" statement in JS files
        autocmd filetype javascript nnoremap <leader>b Odebugger; // eslint-disable-line<esc>
    augroup end "}}}

    augroup tsconfig_files "{{{
        " Auto-detect tsconfig.json files as JSONC
        autocmd BufNewFile,BufRead tsconfig.json setlocal filetype=jsonc
        autocmd BufNewFile,BufRead tsconfig.*.json setlocal filetype=jsonc
    augroup end "}}}

    augroup textile_files "{{{
        au!

        autocmd filetype textile set tw=78 wrap

        " Render YAML front matter inside Textile documents as comments
        autocmd filetype textile syntax region frontmatter start=/\%^---$/ end=/^---$/
        autocmd filetype textile highlight link frontmatter Comment
    augroup end "}}}

    augroup git_files "{{{
        au!

        " Don't remember the last cursor position when editing commit
        " messages, always start on line 1
        autocmd filetype gitcommit call setpos('.', [0, 1, 1, 0])
    augroup end "}}}
endif
" }}}

" Restore cursor position upon reopening files {{{
autocmd BufReadPost *
    \ if &filetype != "gitcommit" && line("'\"") > 0 && line("'\"") <= line("$") |
    \   exe "normal! g`\"" |
    \ endif
" }}}

" Common abbreviations / misspellings {{{
source ~/.config/nvim/autocorrect.vim
" }}}

" Extra vi-compatibility {{{
" set extra vi-compatible options
set cpoptions+=$     " when changing a line, don't redisplay, but put a '$' at
                     " the end during the change
set formatoptions-=o " don't start new lines w/ comment leader on pressing 'o'
au filetype vim set formatoptions-=o
                     " somehow, during vim filetype detection, this gets set
                     " for vim files, so explicitly unset it again
au filetype crontab setlocal backupcopy=yes
                     " editing crontab files needs to happen in-place
" }}}

" Creating underline/overline headings for markup languages
" Inspired by http://sphinx.pocoo.org/rest.html#sections
nnoremap <leader>1 yyPVr=jyypVr=
nnoremap <leader>2 yyPVr*jyypVr*
nnoremap <leader>3 yypVr=
nnoremap <leader>4 yypVr-
nnoremap <leader>5 yypVr^
nnoremap <leader>6 yypVr"

iab lorem Lorem ipsum dolor sit amet, consectetur adipiscing elit
iab llorem Lorem ipsum dolor sit amet, consectetur adipiscing elit.  Etiam lacus ligula, accumsan id imperdiet rhoncus, dapibus vitae arcu.  Nulla non quam erat, luctus consequat nisi
iab lllorem Lorem ipsum dolor sit amet, consectetur adipiscing elit.  Etiam lacus ligula, accumsan id imperdiet rhoncus, dapibus vitae arcu.  Nulla non quam erat, luctus consequat nisi.  Integer hendrerit lacus sagittis erat fermentum tincidunt.  Cras vel dui neque.  In sagittis commodo luctus.  Mauris non metus dolor, ut suscipit dui.  Aliquam mauris lacus, laoreet et consequat quis, bibendum id ipsum.  Donec gravida, diam id imperdiet cursus, nunc nisl bibendum sapien, eget tempor neque elit in tortor

" Smart-quote a paragraph
" vnoremap ' :s/'/’/<cr>

function! ToggleSmartQuotes()
  let l:char = getline('.')[col('.')-1]
  let l:next_char = getline('.')[col('.')-1:col('.')+1]

  if l:char == "'"
    " Determine if the character is at the start of a word
    if col('.') == 1 || getline('.')[col('.')-2] =~ '\s'
      " Start of a word, replace with ‘
      normal! r‘
    else
      " Middle or end of a word, replace with ’
      normal! r’
    endif
  elseif l:next_char == "‘" || l:next_char == "’"
    " Toggle back to single quote
    normal! r'
  elseif l:char == '"'
    " Determine if the character is at the start of a word
    if col('.') == 1 || getline('.')[col('.')-2] =~ '\s'
      " Start of a word, replace with “
      normal! r“
    else
      " Middle or end of a word, replace with ”
      normal! r”
    endif
  elseif l:next_char == "“" || l:next_char == "”"
    " Toggle back to double quote
    normal! r"
  endif
endfunction

" TODO: Combine it with the toggler plugin
" Map the ,, key in normal mode to call the ToggleSmartQuotes function (prose files only)
augroup smart_quotes
    autocmd!
    autocmd FileType markdown,text,html nnoremap <buffer> <silent> ,, :call ToggleSmartQuotes()<CR>
augroup end

" Replace a "-quoted string by a `-quoted one (using vim-surround)
nmap <leader>' mMcs`'cs"''M
nmap <leader>" mMcs`"cs'"'M
nmap <leader>` mMcs"`cs'`'M
"              ^^        ^^ Mark cursor, and jump back at the end
"                ^^^^       Run cs"` vim-surround macro
"                    ^^^^   Run cs'` vim-surround macro (in case it was a single-quoted string)

"set guifont=Anonymous\ for\ Powerline:h12 linespace=2
"set guifont=Droid\ Sans\ Mono:h14 linespace=0
"set guifont=Mensch\ for\ Powerline:h14 linespace=0
"set guifont=saxMono:h14 linespace=3
"set guifont=Ubuntu\ Mono:h18 linespace=3
set guifont=Source\ Code\ Pro\ Light:h10 linespace=0

if has("gui_running")
    " Remove toolbar, left scrollbar and right scrollbar
    set guioptions-=T
    set guioptions-=l
    set guioptions-=L
    set guioptions-=r
    set guioptions-=R
    set guifont=Source\ Code\ Pro\ Light:h13 linespace=0
endif

colorscheme OceanicNext

" Folded lines: a lighter background than the cursor line, and their text in
" the normal text colour (MyFoldText colours the rest by syntax)
highlight Folded guibg=#3d4751
execute 'highlight FoldedText guifg=' . synIDattr(hlID('Normal'), 'fg#')

" Pulse ------------------------------------------------------------------- {{{

function! PulseCursorLine()
    setlocal cursorline

    redir => old_hi
        silent execute 'hi CursorLine'
    redir END
    let old_hi = split(old_hi, '\n')[0]
    let old_hi = substitute(old_hi, 'xxx', '', '')

    hi CursorLine guibg=#3a3a3a
    redraw
    sleep 14m

    hi CursorLine guibg=#4a4a4a
    redraw
    sleep 10m

    hi CursorLine guibg=#3a3a3a
    redraw
    sleep 14m

    hi CursorLine guibg=#2a2a2a
    redraw
    sleep 10m

    execute 'hi ' . old_hi
    setlocal nocursorline
endfunction

" }}}

" Powerline configuration ------------------------------------------------- {{{

let g:Powerline_symbols = 'compatible'
"let g:Powerline_symbols = 'fancy'

" }}}

" JavaScript configuration ------------------------------------------------ {{{

let g:javascript_plugin_jsdoc = 0
" let g:javascript_plugin_flow = 1

" }}}

" Astro configuration ----------------------------------------------------- {{{

" Neovim vendors wuelnerdotexe's astro syntax, so no plugin is needed. It
" defaults to sourcing syntax/javascript.vim for the `---` frontmatter, and
" JavaScript reads `interface` as a reserved word rather than a block opener,
" so the closing brace of every `interface Props {}` lights up as
" jsParensError. This switches the fence to TypeScript, which is what is
" actually written there.
let g:astro_typescript = 'enable'

" }}}

" fzf config -------------------------------------------------------------- {{{

" Invoke fzf, but CommandT style
nnoremap <leader>t :Files<cr>
nnoremap <leader>. :Tags<cr>

" Run Git blame on the current line or the selected block
nnoremap <leader>b :execute '!git blame % -L' . line('.') . ',' . line('.') . ' --abbrev=6'<cr>
vnoremap <leader>b :<c-u>execute '!git blame % -L' . line("'<") . ',' . line("'>") . ' --abbrev=6'<cr>

" ------------------------------------------------------------------------- }}}

" Learn Vim Script the Hard Way Exercises
"noremap - ddp
"noremap _ ddkP

" C-U in insert/normal mode, to uppercase the word under cursor
inoremap <c-u> <esc>viwUea
nnoremap <c-u> viwUe

" Quote words under cursor
" nnoremap <leader>" viW<esc>a"<esc>gvo<esc>i"<esc>gvo<esc>3l
" nnoremap <leader>' viW<esc>a'<esc>gvo<esc>i'<esc>gvo<esc>3l

" " Quote current selection
" " TODO: This only works for selections that are created "forwardly"
" vnoremap <leader>" <esc>a"<esc>gvo<esc>i"<esc>gvo<esc>ll
" vnoremap <leader>' <esc>a'<esc>gvo<esc>i'<esc>gvo<esc>ll

" Use shift-H and shift-L for move to beginning/end
nnoremap H 0
nnoremap L $

" Define operator-pending mappings to quickly apply commands to function names
" and/or parameter lists in the current line
onoremap inf :<c-u>normal! 0f(hviw<cr>
onoremap anf :<c-u>normal! 0f(hvaw<cr>
onoremap in( :<c-u>normal! 0f(vi(<cr>
onoremap an( :<c-u>normal! 0f(va(<cr>

" "Next" tag
onoremap int :<c-u>normal! 0f<vit<cr>
onoremap ant :<c-u>normal! 0f<vat<cr>

" Function argument selection (change "around argument", change "inside argument")
onoremap ia :<c-u>execute "normal! ?[,(]\rwv/[),]\rh"<cr>
vnoremap ia :<c-u>execute "normal! ?[,(]\rwv/[),]\rh"<cr>

" Split previously opened file ('#') in a split window
nnoremap <leader>sh :execute "leftabove vsplit" bufname('#')<cr>
nnoremap <leader>sl :execute "rightbelow vsplit" bufname('#')<cr>

" Grep searches
"nnoremap <leader>g :silent execute "grep! -R " . shellescape('<cword>') . " ."<cr>:copen 12<cr>
"nnoremap <leader>G :silent execute "grep! -R " . shellescape('<cWORD>') . " ."<cr>:copen 12<cr>

" Switch from block-cursor to vertical-line-cursor when going into/out of
" insert mode
let &t_SI = "\<Esc>]50;CursorShape=1\x7"
let &t_EI = "\<Esc>]50;CursorShape=0\x7"

" Configure vim-expand-region, for easy selection precision {{{

vmap v <Plug>(expand_region_expand)
vmap <C-v> <Plug>(expand_region_shrink)

let g:expand_region_text_objects = {
   \ 'iw'  : 0,
   \ 'i"'  : 1,
   \ 'i''' : 1,
   \ 'a"'  : 0,
   \ 'a''' : 0,
   \ 'i)'  : 1,
   \ 'i}'  : 1,
   \ 'i]'  : 1,
   \ 'a)'  : 1,
   \ 'a}'  : 1,
   \ 'a]'  : 1,
   \ }

" }}}

" " For nvim-lspconfig {{{
" " See https://github.com/neovim/nvim-lspconfig#keybindings-and-completion

" lua << EOF
" -- local nvim_lsp = require('lspconfig')
" -- 
" -- -- Use an on_attach function to only map the following keys
" -- -- after the language server attaches to the current buffer
" -- local on_attach = function(client, bufnr)
" --   local function buf_set_keymap(...) vim.api.nvim_buf_set_keymap(bufnr, ...) end
" --   local function buf_set_option(...) vim.api.nvim_buf_set_option(bufnr, ...) end
" -- 
" --   -- Enable completion triggered by <c-x><c-o>
" --   buf_set_option('omnifunc', 'v:lua.vim.lsp.omnifunc')
" -- 
" --   -- Mappings.
" --   local opts = { noremap=true, silent=true }
" -- 
" --   -- See `:help vim.lsp.*` for documentation on any of the below functions
" --   buf_set_keymap('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<CR>', opts)
" --   buf_set_keymap('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>', opts)
" --   buf_set_keymap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
" --   buf_set_keymap('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
" --   buf_set_keymap('n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
" --   buf_set_keymap('n', '<space>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
" --   buf_set_keymap('n', '<space>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
" --   buf_set_keymap('n', '<space>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
" --   buf_set_keymap('n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
" --   buf_set_keymap('n', '<space>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
" --   buf_set_keymap('n', '<space>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
" --   buf_set_keymap('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
" --   buf_set_keymap('n', '<space>e', '<cmd>lua vim.lsp.diagnostic.show_line_diagnostics()<CR>', opts)
" --   buf_set_keymap('n', '[d', '<cmd>lua vim.lsp.diagnostic.goto_prev()<CR>', opts)
" --   buf_set_keymap('n', ']d', '<cmd>lua vim.lsp.diagnostic.goto_next()<CR>', opts)
" --   buf_set_keymap('n', '<space>q', '<cmd>lua vim.lsp.diagnostic.set_loclist()<CR>', opts)
" --   buf_set_keymap('n', '<space>f', '<cmd>lua vim.lsp.buf.formatting()<CR>', opts)
" -- 
" -- end
" -- 
" -- Use a loop to conveniently call 'setup' on multiple servers and
" -- map buffer local keybindings when the language server attaches
" -- local servers = { 'flow', }  -- 'tsserver' }
" -- for _, lsp in ipairs(servers) do
" --   nvim_lsp[lsp].setup {
" --     on_attach = on_attach,
" --     flags = {
" --       debounce_text_changes = 150,
" --     }
" --   }
" -- end


" -- For rust
" -- require('rust-tools').setup({
" --     tools = { -- rust-tools options
" --         autoSetHints = true,
" --         hover_with_actions = true,
" --         inlay_hints = {
" --             show_parameter_hints = false,
" --             parameter_hints_prefix = "",
" --             other_hints_prefix = "  ",
" --         },
" --     },
" -- 
" --     -- all the opts to send to nvim-lspconfig
" --     -- these override the defaults set by rust-tools.nvim
" --     -- see https://github.com/neovim/nvim-lspconfig/blob/master/doc/server_configurations.md#rust_analyzer
" --     server = {
" --         -- on_attach is a callback called when the language server attachs to the buffer
" --         -- on_attach = on_attach,
" --         settings = {
" --             -- to enable rust-analyzer settings visit:
" --             -- https://github.com/rust-analyzer/rust-analyzer/blob/master/docs/user/generated_config.adoc
" --             ["rust-analyzer"] = {
" --                 -- enable clippy on save
" --                 checkOnSave = {
" --                     command = "clippy"
" --                 },
" --             }
" --         }
" --     },
" -- })

" EOF

" " }}}

" Configure ArgWrap
let g:argwrap_tail_comma = 1
nnoremap <leader>w :ArgWrap<cr>

" grep/Ack/Ag for the word under cursor
" vnoremap <leader>a y:grep! "\b<c-r>"\b"<cr>:cw<cr>
" nnoremap <leader>a :grep! "\b<c-r><c-w>\b"
" vnoremap <leader>a y:Ag <c-r><cr>:cw<cr>
" nnoremap <leader>a :Ag <c-r><c-w>
" nnoremap K *N:grep! "\b<c-r><c-w>\b"<cr>:cw<cr>

" Search the entire repo with ripgrep using \
" or search for the word-under-cursor using ,f
nnoremap \ :Rg ""<left>
nnoremap \\ :Rg "\b<c-r><c-w>\b"<cr>
" nnoremap <leader>f :Rg "\b<c-r><c-w>\b"<cr>

" Triggers global-search-and-replace. Prompts for a replacement string and
" will replace all matches from the previous search command.
" nnoremap <leader>r :%s//
nnoremap <leader>r :let @/='\<<C-R>=expand("<cword>")<CR>\>'<CR>:set hls<CR>:%s//

" ------ OLD STUFF, reconsider using ripgrep here ---------------------
" Use The Silver Searcher over grep, iff possible
if executable('ag')
   " Use ag over grep
   set grepprg=ag\ --nogroup\ --nocolor
endif

" Define "Ag" command
command -nargs=+ -complete=file -bar Ag silent! grep! <args> | cwindow | redraw!
" ------ OLD STUFF, reconsider using ripgrep here ---------------------

" Neoformat {{{

let g:neoformat_run_all_formatters = 1
let g:neoformat_try_formatprg = 0

" let g:neoformat_verbose = 1
let g:neoformat_only_msg_on_error = 1

" let g:neoformat_graphql_prettier         = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }
" let g:neoformat_javascript_prettier      = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }
" let g:neoformat_javascriptreact_prettier = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }
" let g:neoformat_json_prettier            = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }
" let g:neoformat_markdown_prettier        = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }
" let g:neoformat_pegjs_prettier           = { 'exe': 'prettier', 'args': ['--write', '--config', '.prettierrc'], 'replace': 1 }
" let g:neoformat_typescript_prettier      = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }
" let g:neoformat_typescriptreact_prettier = { 'exe': 'prettier', 'args': ['--write', ], 'replace': 1 }

" let g:neoformat_graphql_eslint         = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }
" let g:neoformat_javascript_eslint      = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }
" let g:neoformat_javascriptreact_eslint = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }
" let g:neoformat_json_eslint            = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }
" let g:neoformat_markdown_eslint        = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }
" let g:neoformat_pegjs_eslint           = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }
" let g:neoformat_typescript_eslint = {
"     \ 'exe': 'echo',
"     \ 'args': ['eslint', '--fix'],
"     \ 'replace': 1,
"     \ }
" let g:neoformat_typescriptreact_eslint = { 'exe': 'eslint', 'args': ['--fix'], 'replace': 1 }

let g:neoformat_enabled_graphql         = ['eslint', 'prettier']
let g:neoformat_enabled_javascript      = ['eslint', 'prettier']
let g:neoformat_enabled_javascriptreact = ['eslint', 'prettier']
let g:neoformat_enabled_json            = ['prettier']
let g:neoformat_enabled_markdown        = ['prettier']
let g:neoformat_enabled_pegjs           = ['prettier']

" NOTE: Neoformat only comes with TypeScript config using eslint_d. To enable
" this, run `npm install -g eslint_d` to install `eslint_d` globally once.
" After that, this starts working magically for all TypeScript projects.
let g:neoformat_enabled_typescript      = ['eslint_d', 'prettier']
let g:neoformat_enabled_typescriptreact = ['eslint_d', 'prettier']

" NOTE: Neoformat ships no astro definition, so this one is spelled out.
" Formatting .astro needs prettier-plugin-astro, which prettier resolves
" relative to the project's .prettierrc -- so the project's own prettier has to
" be the one on PATH (direnv `layout node` in that directory).
let g:neoformat_astro_prettier = {
  \ 'exe': 'prettier',
  \ 'args': ['--stdin-filepath', '"%:p"'],
  \ 'stdin': 1,
  \ }
let g:neoformat_enabled_astro = ['prettier']

" Enable format-on-save
augroup fmt
  autocmd!
  autocmd BufWritePre * Neoformat
augroup END

" }}}

" Neomake {{{

let g:neomake_open_list = 2
let g:neomake_javascript_enabled_makers = ['eslint']
let g:neomake_typescript_enabled_makers = ['eslint']
let g:neomake_javascriptreact_enabled_makers = ['eslint']
let g:neomake_typescriptreact_enabled_makers = ['eslint']

let g:neomake_javascriptreact_eslint = {
      \ 'args': ['--format=compact'],
      \ 'errorformat': '%E%f: line %l\, col %c\, Error - %m,' .
      \   '%W%f: line %l\, col %c\, Warning - %m,%-G,%-G%*\d problems%#',
      \ 'cwd': '%:p:h',
      \ 'output_stream': 'stdout',
      \ }

" When writing a buffer (no delay), and on normal mode changes (after 100ms).
call neomake#configure#automake('nw', 500)

" }}}

" Elm!
let g:elm_format_autosave = 1

" Switch.vim! {{{

let g:switch_mapping = "!"
let g:switch_custom_definitions =
  \ [
  \   {
  \     '\<x\(\d*\)\>': 'y\1',
  \     '\<y\(\d*\)\>': 'x\1',
  \   },
  \   {
  \     '\C\<it(':             'it.only(',
  \     '\C\<it\.only(':       'it.skip(',
  \     '\C\<it\.skip(':       'it(',
  \   },
  \   {
  \     '\C\<describe(':       'describe.only(',
  \     '\C\<describe\.only(': 'describe.skip(',
  \     '\C\<describe\.skip(': 'describe(',
  \   },
  \   switch#NormalizedCase(['width', 'height']),
  \   switch#NormalizedCaseWords(['always', 'never']),
  \   switch#NormalizedCaseWords(['min', 'max']),
  \   switch#NormalizedCaseWords(['first', 'last']),
  \   switch#NormalizedCaseWords(['before', 'after']),
  \   switch#NormalizedCaseWords(['enable', 'disable']),
  \   switch#NormalizedCaseWords(['enabled', 'disabled']),
  \   switch#NormalizedCaseWords(['include', 'exclude']),
  \   switch#NormalizedCaseWords(['show', 'hide']),
  \   switch#NormalizedCaseWords(['top', 'bottom']),
  \   switch#NormalizedCaseWords(['left', 'right']),
  \   switch#NormalizedCaseWords(['asc', 'desc']),
  \   switch#Words(['null', 'undefined']),
  \   switch#Words(['let', 'const']),
  \   switch#Words(['GET', 'POST', 'PUT', 'PATCH', 'DELETE']),
  \ ]

autocmd FileType gitrebase let b:switch_custom_definitions =
   \ [
   \   ['pick', 'fixup', 'squash', 'reword', 'edit', 'exec']
   \ ]

" }}}


" Helper to display the current syntax highlighting group under cursor {{{

function! SynStack ()
    for i1 in synstack(line("."), col("."))
        let i2 = synIDtrans(i1)
        let n1 = synIDattr(i1, "name")
        let n2 = synIDattr(i2, "name")
        echo n1 "->" n2
    endfor
endfunction
map gm :call SynStack()<CR>

" }}}

" Convert current filename to the clipboard
" ,cs = copy short name (relative path)
" ,cl = copy long name  (fully expanded absolute path)
nmap ,cs :let @*=expand("%")<CR>:echom "Copied '" . @* . "' to clipboard"<CR>
nmap ,cl :let @*=expand("%") . ':' . line('.')<CR>:echom "Copied '" . @* . "' to clipboard"<CR>
nmap ,cf :let @*=expand("%:p")<CR>:echom "Copied '" . @* . "' to clipboard"<CR>
