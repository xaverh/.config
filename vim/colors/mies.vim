vim9script

# Mies.vim — Bauhaus monochrome colorscheme (Vim9script rewrite)
# Original: https://github.com/jaredgorski/Mies.vim
# Inspired by Mies van der Rohe architecture and Dieter Rams' Braun ET66
# License: MIT
#
# Semantically parametrized: one set of highlight definitions,
# two palette mappings (light / dark).

hi clear
if exists('syntax_on')
  syntax reset
endif

g:colors_name = 'mies'

# ---------------------------------------------------------------------------
# Raw palette (all unique colors used by the original)
# ---------------------------------------------------------------------------
const raw = {
  black1:   { gui: '#080808', cterm: '232' },
  black2:   { gui: '#121212', cterm: '233' },
  black3:   { gui: '#1c1c1c', cterm: '234' },
  black4:   { gui: '#262626', cterm: '235' },
  gray1:    { gui: '#3E3D32', cterm: '237' },
  gray2:    { gui: '#49483E', cterm: '239' },
  gray3:    { gui: '#767676', cterm: '243' },
  gray4:    { gui: '#949494', cterm: '246' },
  gray5:    { gui: '#B0B0B0', cterm: '249' },
  gray6:    { gui: '#C6C6C6', cterm: '251' },
  white1:   { gui: '#D0D0D0', cterm: '252' },
  white2:   { gui: '#FFFFFF', cterm: '231' },
  blue:     { gui: '#5F8787', cterm: '66'  },
  green1:   { gui: '#008700', cterm: '28'  },
  green2:   { gui: '#00af5f', cterm: '35'  },
  gold1:    { gui: '#8E700B', cterm: '136' },
  gold2:    { gui: '#D7AF00', cterm: '178' },
  brown:    { gui: '#5F5F00', cterm: '58'  },
  red:      { gui: '#D70000', cterm: '160' },
  none:     { gui: 'NONE',    cterm: 'NONE' },
}

# ---------------------------------------------------------------------------
# Semantic roles — filled differently for light vs dark
# ---------------------------------------------------------------------------
def GetPalette(): dict<dict<string>>
  if &background == 'light'
    return {
      # Core
      fg:           raw.black1,
      bg:           raw.white2,
      fg_dim:       raw.gray3,
      fg_muted:     raw.gray1,
      fg_subtle:    raw.gray4,

      # UI chrome
      bg_soft:      raw.white1,
      bg_softer:    raw.gray6,
      bg_mid:       raw.gray5,
      bg_strong:    raw.gray4,
      bg_dark:      raw.gray1,
      bg_darker:    raw.black4,
      bg_popup:     raw.gray6,
      bg_selected:  raw.gray4,
      bg_visual:    raw.gray5,
      bg_cursor:    raw.black3,
      fg_cursor:    raw.white2,
      bg_status:    raw.gray1,
      fg_status:    raw.white2,
      fg_status_nc: raw.gray6,
      bg_sign:      raw.gray1,
      bg_fold:      raw.black4,
      fg_fold:      raw.gray6,
      fg_line_nr:   raw.black3,
      bg_line_nr:   raw.gray6,
      fg_cursor_nr: raw.black1,
      bg_cursor_nr: raw.gray5,
      bg_vert:      raw.gray3,
      fg_vert:      raw.black1,

      # Accents
      search_fg:    raw.gold2,
      search_bg:    raw.gray1,
      gold:         raw.gold2,
      green:        raw.green1,
      red:          raw.red,
      blue:         raw.blue,
      brown:        raw.brown,
      warning_fg:   raw.gold2,
      warning_bg:   raw.black3,

      # Diff (non-diff-mode defaults; overridden below when &diff)
      diff_add_fg:    raw.black1,
      diff_add_bg:    raw.green1,
      diff_change_fg: raw.black1,
      diff_change_bg: raw.gold2,
      diff_delete_fg: raw.black1,
      diff_delete_bg: raw.red,
      diff_text_fg:   raw.gray1,
      diff_text_bg:   raw.blue,

      # Plugins
      buf_active_fg:  raw.black1,
      buf_active_bg:  raw.gray3,
      buf_current_fg: raw.black1,
      buf_current_bg: raw.gray4,
      buf_fill_fg:    raw.black1,
      buf_fill_bg:    raw.white2,
      buf_hidden_fg:  raw.gray3,
      buf_hidden_bg:  raw.black3,
    }
  else
    return {
      # Core
      fg:           raw.white1,
      bg:           raw.black2,
      fg_dim:       raw.gray3,
      fg_muted:     raw.gray4,
      fg_subtle:    raw.gray4,

      # UI chrome
      bg_soft:      raw.black3,
      bg_softer:    raw.black4,
      bg_mid:       raw.gray2,
      bg_strong:    raw.gray2,
      bg_dark:      raw.gray1,
      bg_darker:    raw.black2,
      bg_popup:     raw.black4,
      bg_selected:  raw.gray2,
      bg_visual:    raw.gray2,
      bg_cursor:    raw.white1,
      fg_cursor:    raw.black2,
      bg_status:    raw.white1,
      fg_status:    raw.black2,
      fg_status_nc: raw.gray1,
      bg_sign:      raw.black3,
      bg_fold:      raw.black2,
      fg_fold:      raw.gray6,
      fg_line_nr:   raw.gray4,
      bg_line_nr:   raw.black4,
      fg_cursor_nr: raw.white1,
      bg_cursor_nr: raw.gray1,
      bg_vert:      raw.gray3,
      fg_vert:      raw.black2,

      # Accents
      search_fg:    raw.black2,
      search_bg:    raw.gold1,
      gold:         raw.gold1,
      green:        raw.green2,
      red:          raw.red,
      blue:         raw.blue,
      brown:        raw.brown,
      warning_fg:   raw.black2,
      warning_bg:   raw.gold1,

      # Diff defaults
      diff_add_fg:    raw.black2,
      diff_add_bg:    raw.green2,
      diff_change_fg: raw.black2,
      diff_change_bg: raw.gold1,
      diff_delete_fg: raw.white1,
      diff_delete_bg: raw.red,
      diff_text_fg:   raw.black2,
      diff_text_bg:   raw.blue,

      # Plugins
      buf_active_fg:  raw.white1,
      buf_active_bg:  raw.gray2,
      buf_current_fg: raw.black2,
      buf_current_bg: raw.gray5,
      buf_fill_fg:    raw.black2,
      buf_fill_bg:    raw.black2,
      buf_hidden_fg:  raw.gray3,
      buf_hidden_bg:  raw.black4,
    }
  endif
enddef

# ---------------------------------------------------------------------------
# Highlight helper
# ---------------------------------------------------------------------------
def Hi(group: string, fg: dict<string>, bg: dict<string>, attr: string = 'none')
  if fg.gui != 'NONE'
    execute $'hi {group} guifg={fg.gui} ctermfg={fg.cterm}'
  endif
  if bg.gui != 'NONE'
    execute $'hi {group} guibg={bg.gui} ctermbg={bg.cterm}'
  endif
  if attr != '' && attr != 'none'
    execute $'hi {group} gui={attr} cterm={attr}'
  endif
enddef

# ---------------------------------------------------------------------------
# Apply theme
# ---------------------------------------------------------------------------
const p = GetPalette()
const none = raw.none

# Editor
Hi('ColorColumn',   none,          p.bg_strong)
Hi('Cursor',        p.fg_cursor,   p.bg_cursor)
Hi('CursorColumn',  none,          p.bg_soft)
Hi('CursorLine',    none,          p.bg_softer)
Hi('CursorLineNr',  p.fg_cursor_nr, p.bg_cursor_nr)
Hi('Directory',     p.fg,          none)
Hi('FoldColumn',    p.fg_fold,     p.bg_fold)
Hi('Folded',        p.fg_subtle,   none)
Hi('IncSearch',     p.search_fg,   p.search_bg)
Hi('LineNr',        p.fg_line_nr,  p.bg_line_nr)
Hi('MatchParen',    p.fg,          p.bg_strong)
Hi('Normal',        p.fg,          p.bg)
Hi('Pmenu',         p.fg,          p.bg_popup)
Hi('PmenuSel',      p.fg_cursor,   p.bg_selected)
Hi('Search',        p.search_fg,   p.search_bg)
Hi('SignColumn',    none,          p.bg_sign)
Hi('StatusLine',    p.fg_status,   p.bg_status)
Hi('StatusLineNC',  p.fg_status_nc, p.bg_status)
Hi('VertSplit',     p.fg_vert,     p.bg_vert)
Hi('Visual',        none,          p.bg_visual)

# Syntax / General (mostly primary fg)
Hi('Boolean',       p.fg,          none)
Hi('Character',     p.fg,          none)
Hi('Comment',       p.fg_dim,      none)
Hi('Conditional',   p.fg,          none)
Hi('Constant',      p.fg,          none)
Hi('Define',        p.fg,          none)
Hi('ErrorMsg',      p.fg,          p.red)
Hi('Float',         p.fg,          none)
Hi('Function',      p.fg,          none)
Hi('Identifier',    p.fg,          none)
Hi('Keyword',       p.fg,          none)
Hi('Label',         p.fg,          none)
Hi('NonText',       p.fg_muted,    none)
Hi('Number',        p.fg,          none)
Hi('Operator',      p.fg,          none)
Hi('PreProc',       p.fg,          none)
Hi('Special',       p.fg,          none)
Hi('SpecialKey',    p.fg,          none)
Hi('SpellBad',      p.red,         none, 'italic,undercurl')
Hi('SpellCap',      p.fg,          none, 'italic,undercurl')
Hi('SpellLocal',    p.fg,          none, 'undercurl')
Hi('Statement',     p.fg,          none)
Hi('StorageClass',  p.fg,          none)
Hi('String',        p.fg,          none)
Hi('Tag',           p.fg,          none)
Hi('Title',         none,          none, 'bold')
Hi('Todo',          p.fg_dim,      none, 'inverse,bold')
Hi('Type',          none,          none)
Hi('Underlined',    none,          none, 'underline')
Hi('WarningMsg',    p.warning_fg,  p.warning_bg)

# Diff (respects &diff)
if &diff
  if &background == 'light'
    Hi('DiffAdd',    raw.white2, p.green)
    Hi('DiffChange', raw.white2, p.brown)
    Hi('DiffDelete', p.red,      p.brown)
    Hi('DiffText',   p.fg_muted, p.blue)
  else
    Hi('DiffAdd',    p.bg,       p.green)
    Hi('DiffChange', p.bg,       p.gold)
    Hi('DiffDelete', p.red,      p.brown)
    Hi('DiffText',   p.bg,       p.blue)
  endif
else
  if &background == 'light'
    Hi('DiffAdd',    p.fg,       p.green)
    Hi('DiffChange', p.gold,     p.bg_dark)
    Hi('DiffDelete', p.fg,       p.red)
    Hi('DiffText',   p.fg_cursor, p.blue)
  else
    Hi('DiffAdd',    p.green,    none)
    Hi('DiffChange', p.gold,     none)
    Hi('DiffDelete', p.red,      none)
    Hi('DiffText',   p.bg,       p.blue)
  endif
endif

# Plugins
Hi('TodoContext',      p.fg, none)
Hi('TodoDate',         p.fg, none)
Hi('TodoDone',         p.fg_dim, none)
Hi('TodoPriorityA',    p.fg, none)
Hi('TodoPriorityB',    p.fg, none)
Hi('TodoPriorityC',    p.fg, none)
Hi('TodoProject',      p.fg, none)

Hi('BufTabLineActive',  p.buf_active_fg,  p.buf_active_bg)
Hi('BufTabLineCurrent', p.buf_current_fg, p.buf_current_bg)
Hi('BufTabLineFill',    p.buf_fill_fg,    p.buf_fill_bg)
Hi('BufTabLineHidden',  p.buf_hidden_fg,  p.buf_hidden_bg)
