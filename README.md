# Glacier Ice for Vim and Neovim

A cool ice-blue color scheme with a light and a dark version. It follows `background`, so one name covers both.

- All syntax colors reach at least 4.5:1 contrast (WCAG AA) on the normal background, the cursor line and the visual selection. Comments are checked on the first two.
- 24-bit colors in gVim, MacVim or with `termguicolors`; a 256-color fallback that passes the same check.
- Covers syntax, UI, diff, spell, the popup menu and `:terminal`.

## Install

Copy `colors/glacier_ice.vim` to `~/.vim/colors/` (Neovim: `~/.config/nvim/colors/`) and add to your vimrc:

```vim
set termguicolors
set background=light   " or dark
colorscheme glacier_ice
```

The file is generated: `python3 build.py` rewrites it and fails if any text pair drops below 4.5:1.

Made by [DIVELUX Wellness](https://diveluxwellness.com/). MIT license. Written with AI assistance.
