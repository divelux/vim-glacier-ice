#!/usr/bin/env python3
"""Build colors/glacier_ice.vim (light + dark) and check WCAG contrast."""
import re,sys
def lum(h):
    c=[int(h[i:i+2],16)/255 for i in(1,3,5)]
    c=[x/12.92 if x<=.03928 else((x+.055)/1.055)**2.4 for x in c]
    return .2126*c[0]+.7152*c[1]+.0722*c[2]
def ratio(a,b):
    x,y=sorted((lum(a),lum(b)),reverse=True); return (x+.05)/(y+.05)
LV=[0,95,135,175,215,255]
PAL={16+36*r+6*g+b:'#%02x%02x%02x'%(LV[r],LV[g],LV[b]) for r in range(6) for g in range(6) for b in range(6)}
PAL.update({232+i:'#%02x%02x%02x'%((8+10*i,)*3) for i in range(24)})
OV={'#1f4a63':237,'#c6e3f3':254}
def near(h):
    if h in OV: return OV[h]
    t=[int(h[i:i+2],16) for i in(1,3,5)]
    return min(PAL,key=lambda k:sum((a-int(PAL[k][i:i+2],16))**2 for a,i in zip(t,(1,3,5))))
L=dict(bg='#f1f7fa',fg='#0f2733',mut='#46626f',panel='#dfeaf1',bar='#c9dce7',line='#e4eff5',sel='#c6e3f3',border='#7fa3b7',faint='#8fabba',
 blue='#0c5c88',teal='#0b5f5c',green='#2c5e2a',violet='#5a3f94',rose='#8f2350',amber='#744a00',red='#a3201c',
 search='#f3dd96',inc='#f5c07f',add='#d6ecd9',chg='#d9e6f7',dele='#f6dcdc',txt='#b7d3f2',menu='#ffffff')
D=dict(bg='#0d1b24',fg='#d9e8f0',mut='#8ba7b6',panel='#142733',bar='#1f3a4a',line='#132530',sel='#1f4a63',border='#3f6579',faint='#4f7082',
 blue='#7cc4ee',teal='#74d3c9',green='#a3d39a',violet='#bda9f0',rose='#f0a0bf',amber='#e6c27a',red='#ff9a92',
 search='#5c4a12',inc='#7a4a10',add='#16382a',chg='#17324d',dele='#45202a',txt='#24527d',menu='#142733')
G=[('Normal','fg','bg',''),('Comment','mut','','italic'),('Constant','violet','',''),('String','green','',''),('Number','violet','',''),('Boolean','violet','','bold'),
('Identifier','fg','',''),('Function','blue','',''),('Statement','teal','','bold'),('Operator','fg','',''),('PreProc','rose','',''),('Type','amber','',''),('Special','rose','',''),
('Delimiter','fg','',''),('SpecialComment','mut','','bold'),('Underlined','blue','','underline'),('Error','red','dele','bold'),('Todo','blue','sel','bold'),('Title','blue','','bold'),('Directory','blue','',''),
('Cursor','bg','blue',''),('CursorLine','','line',''),('CursorColumn','','line',''),('ColorColumn','','panel',''),('LineNr','mut','panel',''),('CursorLineNr','fg','line','bold'),('SignColumn','mut','panel',''),('FoldColumn','mut','panel',''),('Folded','mut','panel','italic'),
('VertSplit','border','bar',''),('StatusLine','fg','bar','bold'),('StatusLineNC','mut','panel',''),('TabLine','fg','bar',''),('TabLineFill','','bar',''),('TabLineSel','fg','bg','bold'),
('Pmenu','fg','menu',''),('PmenuSel','fg','sel','bold'),('PmenuSbar','','panel',''),('PmenuThumb','','border',''),('Visual','','sel',''),('Search','fg','search',''),('IncSearch','fg','inc','bold'),('MatchParen','fg','sel','bold'),
('NonText','faint','',''),('SpecialKey','faint','',''),('Conceal','mut','',''),('ErrorMsg','red','','bold'),('WarningMsg','amber','','bold'),('MoreMsg','green','','bold'),('ModeMsg','fg','','bold'),('Question','green','','bold'),('WildMenu','fg','sel','bold'),('QuickFixLine','','sel',''),
('DiffAdd','','add',''),('DiffChange','','chg',''),('DiffDelete','red','dele',''),('DiffText','','txt','bold')]
SP=[('SpellBad','red'),('SpellCap','blue'),('SpellRare','violet'),('SpellLocal','green')]
LN=[('lCursor','Cursor'),('CurSearch','IncSearch'),('Whitespace','NonText'),('EndOfBuffer','NonText'),('WinSeparator','VertSplit'),('NormalFloat','Pmenu'),('DiagnosticError','ErrorMsg'),('DiagnosticWarn','WarningMsg'),('DiagnosticInfo','Directory'),('DiagnosticHint','Comment'),('StatusLineTerm','StatusLine'),('StatusLineTermNC','StatusLineNC')]
def block(p):
    o=[]
    def s(k,kind): 
        return (f'gui{kind}={p[k]}',f'cterm{kind}={near(p[k])}') if k else (f'gui{kind}=NONE',f'cterm{kind}=NONE')
    for n,f,b,a in G:
        x,y=s(f,'fg'),s(b,'bg'); a=a or 'NONE'
        o.append(f'  hi {n} {x[0]} {y[0]} gui={a} cterm={a} {x[1]} {y[1]}')
    for n,c in SP: o.append(f'  hi {n} guifg=NONE guibg=NONE gui=undercurl cterm=underline ctermfg=NONE ctermbg=NONE guisp={p[c]}')
    a=[p[k] for k in('fg','red','green','amber','blue','violet','teal','mut')]
    o.append("  let g:terminal_ansi_colors = %s"%([*a,*a]))
    return '\n'.join(o)
bad=[];low=99
for nm,p in(('light',L),('dark',D)):
    texts=['fg','mut','blue','teal','green','violet','rose','amber','red']
    for f in texts:
        for b in['bg','line','sel']:
            if f=='mut' and b=='sel': continue
            for a,c,m in((p[f],p[b],'rgb'),(PAL[near(p[f])],PAL[near(p[b])],'256')):
                r=ratio(a,c); low=min(low,r)
                if r<4.5: bad.append((nm,m,f,b,round(r,2)))
    for n,f,b,_ in G:
        if f in texts and b:
            for a,c,m in((p[f],p[b],'rgb'),(PAL[near(p[f])],PAL[near(p[b])],'256')):
                r=ratio(a,c)
                if r<4.5: bad.append((nm,m,n,round(r,2)))
print('lowest',round(low,2),'bad',bad)
open('colors/glacier_ice.vim','w').write('''" Name:        Glacier Ice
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
'''+block(D)+'\nelse\n'+block(L)+'\nendif\n\n'+'\n'.join(f'hi! link {a} {b}' for a,b in LN)+'''

if has('nvim')
  for s:i in range(16)
    let g:terminal_color_{s:i} = g:terminal_ansi_colors[s:i]
  endfor
endif

" vim: set sw=2 ts=2 et:
''')
sys.exit(bool(bad))
