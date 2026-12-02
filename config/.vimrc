" ====================== 原有全部配置（原样保留）======================
set clipboard=unnamedplus
set mouse=a

set number
set relativenumber

set hlsearch

syntax on

set autoindent
set smartindent

set cursorline

set shiftwidth=4
set tabstop=4

inoremap <C-a> <Esc>I
inoremap <C-e> <Esc>A
nnoremap <C-a> ^
nnoremap <C-e> $
vnoremap <C-a> ^
vnoremap <C-e> $

set ignorecase
set smartcase

call plug#begin()
Plug 'preservim/nerdtree'
Plug 'vim-airline/vim-airline'
Plug 'jiangmiao/auto-pairs'
Plug 'tpope/vim-commentary'
Plug 'connorholyday/vim-snazzy'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

" 1. vim-go：Go语言全能插件（格式化、测试、导包、代码工具）
" Plug 'fatih/vim-go', { 'do': ':GoInstallBinaries' }

" 2. tagbar
Plug 'preservim/tagbar'

" 3. coc.nvim
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" 4. vim-sneak and vim-easymotion配合跳转
Plug 'justinmk/vim-sneak'
Plug 'easymotion/vim-easymotion'

Plug 'solarnz/thrift.vim'

" 5. git
Plug 'tpope/vim-fugitive'
Plug 'airblade/vim-gitgutter'
Plug 'junegunn/gv.vim'

" 6. multi cursor
Plug 'mg979/vim-visual-multi', {'branch': 'master'}
call plug#end()

let mapleader=" "
nnoremap <leader>e :NERDTreeToggle<CR>
colorscheme snazzy

" ========== vim-sneak 基础配置 ==========
let g:sneak#label = 1        " 开启匹配点字母标签（关键！）
let g:sneak#streak = 1       " 支持输入3/4个长字符，如 func、abcde
let g:sneak#s_default_mapping = 1 " 默认 s 触发向前搜索
let g:sneak#S_default_mapping = 1 " S 向后搜索
let g:sneak#prompt = 0       " 关闭底部提示，更干净
let g:sneak#use_ic_scrch = 1 " 智能大小写匹配
" 解决 s 原生删除字符冲突：把原生 s 映射到 zs
nnoremap zs s
vnoremap zs s
onoremap zs s
" ========== 联动 easymotion 增强标签视觉 ==========
nnoremap s <Plug>(easymotion-sn)"

" ====================== 原有配置结束，以下全是新增Go专用配置 ======================
" 1. 全局基础优化：适配Go标准（Go官方规范tab=4，softtab关闭）
set expandtab       " Go统一空格缩进
set softtabstop=4
set shiftround      " 缩进对齐4空格
set encoding=utf-8
set fileencoding=utf-8

" 2. NERDTree 优化（之前问的显示隐藏文件，加进去）
let NERDTreeShowHidden = 1
let NERDTreeIgnore = ['\.node_modules$', '\.DS_Store$']

" 自动识别go文件，切换缩进规则
autocmd FileType go setlocal tabstop=4 shiftwidth=4 softtabstop=4 expandtab


" airline状态栏增加Go信息
let g:airline#extensions#go#enabled = 1
let g:airline#extensions#tagbar#enabled = 1

"=================== coc.nvim ===================
set hidden
set nobackup
set nowritebackup
set updatetime=300
set shortmess+=c

" =============================
" coc.nvim completion keymap
" Ctrl+n next item
" Ctrl+p previous item
" Enter confirm
" =============================


inoremap <silent><expr> <C-n>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ "\<C-n>"


inoremap <silent><expr> <C-p>
      \ coc#pum#visible() ? coc#pum#prev(1) :
      \ "\<C-p>"


inoremap <silent><expr> <CR>
      \ coc#pum#visible() ?
      \ coc#pum#confirm() :
      \ "\<CR>"

function! CheckBackspace() abort
    let col = col('.') - 1
    return !col || getline('.')[col - 1] =~# '\s'
endfunction

" Definition
nmap <silent> gd <Plug>(coc-definition)

" Declaration
nmap <silent> gD <Plug>(coc-declaration)

" References
nmap <silent> gr <Plug>(coc-references)

" Implementation
nmap <silent> gi <Plug>(coc-implementation)

" Type Definition
nmap <silent> gy <Plug>(coc-type-definition)

" Hover
nnoremap <silent> K :call CocActionAsync('doHover')<CR>

" Rename
nmap <leader>rn <Plug>(coc-rename)

" Code Action
nmap <leader>a <Plug>(coc-codeaction)

" Fix
nmap <leader>f <Plug>(coc-fix-current)

" Format
nmap <leader>cf <Plug>(coc-format)

" 下一错误
nmap ]g <Plug>(coc-diagnostic-next)

" 上一错误
nmap [g <Plug>(coc-diagnostic-prev)

autocmd VimLeave * CocStop

" ====================== JavaScript / TypeScript ======================

" 1. JavaScript / TypeScript 文件缩进
augroup javascript_settings
    autocmd!
    autocmd FileType javascript,javascriptreact,typescript,typescriptreact,json setlocal expandtab
    autocmd FileType javascript,javascriptreact,typescript,typescriptreact,json setlocal tabstop=4 shiftwidth=4 softtabstop=4
augroup END

" 2. JSX / TSX 文件类型识别
autocmd BufNewFile,BufRead *.jsx setfiletype javascriptreact
autocmd BufNewFile,BufRead *.tsx setfiletype typescriptreact

" 3. JavaScript / TypeScript 格式化
" 继续使用原来的 <leader>cf
" coc-prettier 优先级高于 tsserver 的格式化服务

" 4. JavaScript / TypeScript 常用映射
" 原有 gd、gr、gi、K 等映射直接复用
