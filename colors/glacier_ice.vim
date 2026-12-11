" Name:        Glacier Ice
" Description: Cool ice-blue color scheme, light and dark. Text passes WCAG AA (4.5:1).
" Maintainer:  DIVELUX
" Website:     https://diveluxwellness.com/
" Source:      https://github.com/divelux/vim-glacier-ice
" Version:     1.0.0
" License:     MIT
" Follows 'background': use :set background=light or :set background=dark

hi clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'glacier_ice'

if &background ==# 'dark'
  hi Normal guifg=#d9e8f0 guibg=#0d1b24 gui=NONE cterm=NONE ctermfg=254 ctermbg=234
  hi Comment guifg=#8ba7b6 guibg=NONE gui=italic cterm=italic ctermfg=109 ctermbg=NONE
  hi Constant guifg=#bda9f0 guibg=NONE gui=NONE cterm=NONE ctermfg=147 ctermbg=NONE
  hi String guifg=#a3d39a guibg=NONE gui=NONE cterm=NONE ctermfg=150 ctermbg=NONE
  hi Number guifg=#bda9f0 guibg=NONE gui=NONE cterm=NONE ctermfg=147 ctermbg=NONE
  hi Boolean guifg=#bda9f0 guibg=NONE gui=bold cterm=bold ctermfg=147 ctermbg=NONE
  hi Identifier guifg=#d9e8f0 guibg=NONE gui=NONE cterm=NONE ctermfg=254 ctermbg=NONE
  hi Function guifg=#7cc4ee guibg=NONE gui=NONE cterm=NONE ctermfg=117 ctermbg=NONE
  hi Statement guifg=#74d3c9 guibg=NONE gui=bold cterm=bold ctermfg=116 ctermbg=NONE
  hi Operator guifg=#d9e8f0 guibg=NONE gui=NONE cterm=NONE ctermfg=254 ctermbg=NONE
  hi PreProc guifg=#f0a0bf guibg=NONE gui=NONE cterm=NONE ctermfg=217 ctermbg=NONE
  hi Type guifg=#e6c27a guibg=NONE gui=NONE cterm=NONE ctermfg=180 ctermbg=NONE
  hi Special guifg=#f0a0bf guibg=NONE gui=NONE cterm=NONE ctermfg=217 ctermbg=NONE
  hi Delimiter guifg=#d9e8f0 guibg=NONE gui=NONE cterm=NONE ctermfg=254 ctermbg=NONE
  hi SpecialComment guifg=#8ba7b6 guibg=NONE gui=bold cterm=bold ctermfg=109 ctermbg=NONE
  hi Underlined guifg=#7cc4ee guibg=NONE gui=underline cterm=underline ctermfg=117 ctermbg=NONE
  hi Error guifg=#ff9a92 guibg=#45202a gui=bold cterm=bold ctermfg=210 ctermbg=236
  hi Todo guifg=#7cc4ee guibg=#1f4a63 gui=bold cterm=bold ctermfg=117 ctermbg=237
  hi Title guifg=#7cc4ee guibg=NONE gui=bold cterm=bold ctermfg=117 ctermbg=NONE
  hi Directory guifg=#7cc4ee guibg=NONE gui=NONE cterm=NONE ctermfg=117 ctermbg=NONE
  hi Cursor guifg=#0d1b24 guibg=#7cc4ee gui=NONE cterm=NONE ctermfg=234 ctermbg=117
  hi CursorLine guifg=NONE guibg=#132530 gui=NONE cterm=NONE ctermfg=NONE ctermbg=235
  hi CursorColumn guifg=NONE guibg=#132530 gui=NONE cterm=NONE ctermfg=NONE ctermbg=235
  hi ColorColumn guifg=NONE guibg=#142733 gui=NONE cterm=NONE ctermfg=NONE ctermbg=235
  hi LineNr guifg=#8ba7b6 guibg=#142733 gui=NONE cterm=NONE ctermfg=109 ctermbg=235
  hi CursorLineNr guifg=#d9e8f0 guibg=#132530 gui=bold cterm=bold ctermfg=254 ctermbg=235
  hi SignColumn guifg=#8ba7b6 guibg=#142733 gui=NONE cterm=NONE ctermfg=109 ctermbg=235
  hi FoldColumn guifg=#8ba7b6 guibg=#142733 gui=NONE cterm=NONE ctermfg=109 ctermbg=235
  hi Folded guifg=#8ba7b6 guibg=#142733 gui=italic cterm=italic ctermfg=109 ctermbg=235
  hi VertSplit guifg=#3f6579 guibg=#1f3a4a gui=NONE cterm=NONE ctermfg=60 ctermbg=237
  hi StatusLine guifg=#d9e8f0 guibg=#1f3a4a gui=bold cterm=bold ctermfg=254 ctermbg=237
  hi StatusLineNC guifg=#8ba7b6 guibg=#142733 gui=NONE cterm=NONE ctermfg=109 ctermbg=235
  hi TabLine guifg=#d9e8f0 guibg=#1f3a4a gui=NONE cterm=NONE ctermfg=254 ctermbg=237
  hi TabLineFill guifg=NONE guibg=#1f3a4a gui=NONE cterm=NONE ctermfg=NONE ctermbg=237
  hi TabLineSel guifg=#d9e8f0 guibg=#0d1b24 gui=bold cterm=bold ctermfg=254 ctermbg=234
  hi Pmenu guifg=#d9e8f0 guibg=#142733 gui=NONE cterm=NONE ctermfg=254 ctermbg=235
  hi PmenuSel guifg=#d9e8f0 guibg=#1f4a63 gui=bold cterm=bold ctermfg=254 ctermbg=237
  hi PmenuSbar guifg=NONE guibg=#142733 gui=NONE cterm=NONE ctermfg=NONE ctermbg=235
  hi PmenuThumb guifg=NONE guibg=#3f6579 gui=NONE cterm=NONE ctermfg=NONE ctermbg=60
  hi Visual guifg=NONE guibg=#1f4a63 gui=NONE cterm=NONE ctermfg=NONE ctermbg=237
  hi Search guifg=#d9e8f0 guibg=#5c4a12 gui=NONE cterm=NONE ctermfg=254 ctermbg=58
  hi IncSearch guifg=#d9e8f0 guibg=#7a4a10 gui=bold cterm=bold ctermfg=254 ctermbg=94
  hi MatchParen guifg=#d9e8f0 guibg=#1f4a63 gui=bold cterm=bold ctermfg=254 ctermbg=237
  hi NonText guifg=#4f7082 guibg=NONE gui=NONE cterm=NONE ctermfg=60 ctermbg=NONE
  hi SpecialKey guifg=#4f7082 guibg=NONE gui=NONE cterm=NONE ctermfg=60 ctermbg=NONE
  hi Conceal guifg=#8ba7b6 guibg=NONE gui=NONE cterm=NONE ctermfg=109 ctermbg=NONE
  hi ErrorMsg guifg=#ff9a92 guibg=NONE gui=bold cterm=bold ctermfg=210 ctermbg=NONE
  hi WarningMsg guifg=#e6c27a guibg=NONE gui=bold cterm=bold ctermfg=180 ctermbg=NONE
  hi MoreMsg guifg=#a3d39a guibg=NONE gui=bold cterm=bold ctermfg=150 ctermbg=NONE
  hi ModeMsg guifg=#d9e8f0 guibg=NONE gui=bold cterm=bold ctermfg=254 ctermbg=NONE
  hi Question guifg=#a3d39a guibg=NONE gui=bold cterm=bold ctermfg=150 ctermbg=NONE
  hi WildMenu guifg=#d9e8f0 guibg=#1f4a63 gui=bold cterm=bold ctermfg=254 ctermbg=237
  hi QuickFixLine guifg=NONE guibg=#1f4a63 gui=NONE cterm=NONE ctermfg=NONE ctermbg=237
  hi DiffAdd guifg=NONE guibg=#16382a gui=NONE cterm=NONE ctermfg=NONE ctermbg=235
  hi DiffChange guifg=NONE guibg=#17324d gui=NONE cterm=NONE ctermfg=NONE ctermbg=236
  hi DiffDelete guifg=#ff9a92 guibg=#45202a gui=NONE cterm=NONE ctermfg=210 ctermbg=236
  hi DiffText guifg=NONE guibg=#24527d gui=bold cterm=bold ctermfg=NONE ctermbg=24
  hi SpellBad guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#ff9a92
  hi SpellCap guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#7cc4ee
  hi SpellRare guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#bda9f0
  hi SpellLocal guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#a3d39a
  let g:terminal_ansi_colors = ['#d9e8f0', '#ff9a92', '#a3d39a', '#e6c27a', '#7cc4ee', '#bda9f0', '#74d3c9', '#8ba7b6', '#d9e8f0', '#ff9a92', '#a3d39a', '#e6c27a', '#7cc4ee', '#bda9f0', '#74d3c9', '#8ba7b6']
else
  hi Normal guifg=#0f2733 guibg=#f1f7fa gui=NONE cterm=NONE ctermfg=235 ctermbg=255
  hi Comment guifg=#46626f guibg=NONE gui=italic cterm=italic ctermfg=59 ctermbg=NONE
  hi Constant guifg=#5a3f94 guibg=NONE gui=NONE cterm=NONE ctermfg=60 ctermbg=NONE
  hi String guifg=#2c5e2a guibg=NONE gui=NONE cterm=NONE ctermfg=237 ctermbg=NONE
  hi Number guifg=#5a3f94 guibg=NONE gui=NONE cterm=NONE ctermfg=60 ctermbg=NONE
  hi Boolean guifg=#5a3f94 guibg=NONE gui=bold cterm=bold ctermfg=60 ctermbg=NONE
  hi Identifier guifg=#0f2733 guibg=NONE gui=NONE cterm=NONE ctermfg=235 ctermbg=NONE
  hi Function guifg=#0c5c88 guibg=NONE gui=NONE cterm=NONE ctermfg=24 ctermbg=NONE
  hi Statement guifg=#0b5f5c guibg=NONE gui=bold cterm=bold ctermfg=23 ctermbg=NONE
  hi Operator guifg=#0f2733 guibg=NONE gui=NONE cterm=NONE ctermfg=235 ctermbg=NONE
  hi PreProc guifg=#8f2350 guibg=NONE gui=NONE cterm=NONE ctermfg=89 ctermbg=NONE
  hi Type guifg=#744a00 guibg=NONE gui=NONE cterm=NONE ctermfg=94 ctermbg=NONE
  hi Special guifg=#8f2350 guibg=NONE gui=NONE cterm=NONE ctermfg=89 ctermbg=NONE
  hi Delimiter guifg=#0f2733 guibg=NONE gui=NONE cterm=NONE ctermfg=235 ctermbg=NONE
  hi SpecialComment guifg=#46626f guibg=NONE gui=bold cterm=bold ctermfg=59 ctermbg=NONE
  hi Underlined guifg=#0c5c88 guibg=NONE gui=underline cterm=underline ctermfg=24 ctermbg=NONE
  hi Error guifg=#a3201c guibg=#f6dcdc gui=bold cterm=bold ctermfg=124 ctermbg=224
  hi Todo guifg=#0c5c88 guibg=#c6e3f3 gui=bold cterm=bold ctermfg=24 ctermbg=254
  hi Title guifg=#0c5c88 guibg=NONE gui=bold cterm=bold ctermfg=24 ctermbg=NONE
  hi Directory guifg=#0c5c88 guibg=NONE gui=NONE cterm=NONE ctermfg=24 ctermbg=NONE
  hi Cursor guifg=#f1f7fa guibg=#0c5c88 gui=NONE cterm=NONE ctermfg=255 ctermbg=24
  hi CursorLine guifg=NONE guibg=#e4eff5 gui=NONE cterm=NONE ctermfg=NONE ctermbg=255
  hi CursorColumn guifg=NONE guibg=#e4eff5 gui=NONE cterm=NONE ctermfg=NONE ctermbg=255
  hi ColorColumn guifg=NONE guibg=#dfeaf1 gui=NONE cterm=NONE ctermfg=NONE ctermbg=254
  hi LineNr guifg=#46626f guibg=#dfeaf1 gui=NONE cterm=NONE ctermfg=59 ctermbg=254
  hi CursorLineNr guifg=#0f2733 guibg=#e4eff5 gui=bold cterm=bold ctermfg=235 ctermbg=255
  hi SignColumn guifg=#46626f guibg=#dfeaf1 gui=NONE cterm=NONE ctermfg=59 ctermbg=254
  hi FoldColumn guifg=#46626f guibg=#dfeaf1 gui=NONE cterm=NONE ctermfg=59 ctermbg=254
  hi Folded guifg=#46626f guibg=#dfeaf1 gui=italic cterm=italic ctermfg=59 ctermbg=254
  hi VertSplit guifg=#7fa3b7 guibg=#c9dce7 gui=NONE cterm=NONE ctermfg=109 ctermbg=253
  hi StatusLine guifg=#0f2733 guibg=#c9dce7 gui=bold cterm=bold ctermfg=235 ctermbg=253
  hi StatusLineNC guifg=#46626f guibg=#dfeaf1 gui=NONE cterm=NONE ctermfg=59 ctermbg=254
  hi TabLine guifg=#0f2733 guibg=#c9dce7 gui=NONE cterm=NONE ctermfg=235 ctermbg=253
  hi TabLineFill guifg=NONE guibg=#c9dce7 gui=NONE cterm=NONE ctermfg=NONE ctermbg=253
  hi TabLineSel guifg=#0f2733 guibg=#f1f7fa gui=bold cterm=bold ctermfg=235 ctermbg=255
  hi Pmenu guifg=#0f2733 guibg=#ffffff gui=NONE cterm=NONE ctermfg=235 ctermbg=231
  hi PmenuSel guifg=#0f2733 guibg=#c6e3f3 gui=bold cterm=bold ctermfg=235 ctermbg=254
  hi PmenuSbar guifg=NONE guibg=#dfeaf1 gui=NONE cterm=NONE ctermfg=NONE ctermbg=254
  hi PmenuThumb guifg=NONE guibg=#7fa3b7 gui=NONE cterm=NONE ctermfg=NONE ctermbg=109
  hi Visual guifg=NONE guibg=#c6e3f3 gui=NONE cterm=NONE ctermfg=NONE ctermbg=254
  hi Search guifg=#0f2733 guibg=#f3dd96 gui=NONE cterm=NONE ctermfg=235 ctermbg=222
  hi IncSearch guifg=#0f2733 guibg=#f5c07f gui=bold cterm=bold ctermfg=235 ctermbg=216
  hi MatchParen guifg=#0f2733 guibg=#c6e3f3 gui=bold cterm=bold ctermfg=235 ctermbg=254
  hi NonText guifg=#8fabba guibg=NONE gui=NONE cterm=NONE ctermfg=109 ctermbg=NONE
  hi SpecialKey guifg=#8fabba guibg=NONE gui=NONE cterm=NONE ctermfg=109 ctermbg=NONE
  hi Conceal guifg=#46626f guibg=NONE gui=NONE cterm=NONE ctermfg=59 ctermbg=NONE
  hi ErrorMsg guifg=#a3201c guibg=NONE gui=bold cterm=bold ctermfg=124 ctermbg=NONE
  hi WarningMsg guifg=#744a00 guibg=NONE gui=bold cterm=bold ctermfg=94 ctermbg=NONE
  hi MoreMsg guifg=#2c5e2a guibg=NONE gui=bold cterm=bold ctermfg=237 ctermbg=NONE
  hi ModeMsg guifg=#0f2733 guibg=NONE gui=bold cterm=bold ctermfg=235 ctermbg=NONE
  hi Question guifg=#2c5e2a guibg=NONE gui=bold cterm=bold ctermfg=237 ctermbg=NONE
  hi WildMenu guifg=#0f2733 guibg=#c6e3f3 gui=bold cterm=bold ctermfg=235 ctermbg=254
  hi QuickFixLine guifg=NONE guibg=#c6e3f3 gui=NONE cterm=NONE ctermfg=NONE ctermbg=254
  hi DiffAdd guifg=NONE guibg=#d6ecd9 gui=NONE cterm=NONE ctermfg=NONE ctermbg=253
  hi DiffChange guifg=NONE guibg=#d9e6f7 gui=NONE cterm=NONE ctermfg=NONE ctermbg=189
  hi DiffDelete guifg=#a3201c guibg=#f6dcdc gui=NONE cterm=NONE ctermfg=124 ctermbg=224
  hi DiffText guifg=NONE guibg=#b7d3f2 gui=bold cterm=bold ctermfg=NONE ctermbg=153
  hi SpellBad guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#a3201c
  hi SpellCap guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#0c5c88
  hi SpellRare guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#5a3f94
  hi SpellLocal guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp=#2c5e2a
  let g:terminal_ansi_colors = ['#0f2733', '#a3201c', '#2c5e2a', '#744a00', '#0c5c88', '#5a3f94', '#0b5f5c', '#46626f', '#0f2733', '#a3201c', '#2c5e2a', '#744a00', '#0c5c88', '#5a3f94', '#0b5f5c', '#46626f']
endif

hi! link lCursor Cursor
hi! link CurSearch IncSearch
hi! link Whitespace NonText
hi! link EndOfBuffer NonText
hi! link WinSeparator VertSplit
hi! link NormalFloat Pmenu
hi! link DiagnosticError ErrorMsg
hi! link DiagnosticWarn WarningMsg
hi! link DiagnosticInfo Directory
hi! link DiagnosticHint Comment
hi! link StatusLineTerm StatusLine
hi! link StatusLineTermNC StatusLineNC

if has('nvim')
  for s:i in range(16)
    let g:terminal_color_{s:i} = g:terminal_ansi_colors[s:i]
  endfor
endif

" vim: set sw=2 ts=2 et:
