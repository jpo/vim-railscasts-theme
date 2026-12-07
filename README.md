# Railscasts for Vim & Neovim

![Railscasts preview](preview.png)

A deep dark colorscheme for **Neovim** and **Vim 8/9**, inspired by the classic RailsCasts TextMate theme.

Obsidian dark (`#121212`) anchors the editor, crisp off-white (`#E4E4E4`) keeps code clear, and warm Railscasts gold (`#FFC66D`) marks functions and focus. Burnt orange keywords, olive green strings and numbers, steel blue constants and symbols, coral red types, pale lavender instance variables, and warm brown comments carry consistently across syntax, diagnostics, and UI plugins.

## Features

- **Hybrid Lua + Vimscript**: Full Lua theme engine for Neovim (`setup()`, Treesitter, LSP semantic tokens, and rich plugin integrations) plus a complete standalone Vim 8/9 colorscheme in `colors/railscasts.vim` with truecolor and 256-color (`cterm`) support.
- **WCAG AA legibility**: Every primary foreground and syntax color achieves >= 4.5:1 contrast against `#121212`, with exact palette parity between Lua and Vimscript.
- **Configurable**: Transparent backgrounds, dim inactive windows, italic/bold style toggles, terminal ANSI colors, and `on_colors` / `on_highlights` callbacks.
- **Statusline themes included**: Built-in themes for **Lualine** (Neovim) and **Lightline** (Vim).

## Installation

### Neovim (`lazy.nvim`)

```lua
{
  "jpo/vim-railscasts-theme",
  name = "railscasts",
  lazy = false,
  priority = 1000,
  opts = {
    -- See Configuration below
  },
  config = function(_, opts)
    require("railscasts").setup(opts)
    vim.cmd.colorscheme("railscasts")
  end,
}
```

### Vim (`vim-plug`)

```vim
Plug 'jpo/vim-railscasts-theme'
```

Then in your `~/.vimrc`:

```vim
set termguicolors
colorscheme railscasts
```

### Native packages (Vim 8+ / Neovim)

```bash
# Neovim
git clone https://github.com/jpo/vim-railscasts-theme.git \
  ~/.local/share/nvim/site/pack/themes/start/vim-railscasts-theme

# Vim
git clone https://github.com/jpo/vim-railscasts-theme.git \
  ~/.vim/pack/themes/start/vim-railscasts-theme
```

## Configuration

### Neovim (Lua)

Call `setup()` before `colorscheme railscasts` (all options shown with their defaults):

```lua
require("railscasts").setup({
  transparent = false,     -- Do not set background color on Normal/floats/sidebars
  terminal_colors = true,  -- Configure vim.g.terminal_color_0..15
  dim_inactive = false,    -- Dim inactive windows with dark_background (#0D0D0D)
  styles = {
    comments = { italic = true },
    keywords = { italic = false },
    functions = {},
    variables = {},
    types = {},
    strings = {},
    sidebars = "dark",     -- "dark", "transparent", or "normal"
    floats = "dark",       -- "dark", "transparent", or "normal"
  },
  on_colors = function(colors)
    -- Override palette colors before highlights are built
  end,
  on_highlights = function(highlights, colors)
    -- Override or add highlight groups
  end,
})

vim.cmd.colorscheme("railscasts")
```

### Vim (and shared Vim/Neovim `vimrc`)

Set globals before `colorscheme railscasts` (Neovim reads these as baseline defaults too):

```vim
let g:railscasts_transparent     = 0  " 1 for transparent background
let g:railscasts_dim_inactive    = 0  " 1 to dim inactive windows
let g:railscasts_italic_comments = 1  " 0 to disable italic comments
let g:railscasts_italic_keywords = 0  " 1 to enable italic keywords
let g:railscasts_terminal_colors = 1  " 0 to skip setting terminal ANSI colors

colorscheme railscasts
```

## Statusline Themes

### Lualine (Neovim)

```lua
require("lualine").setup({
  options = {
    theme = "railscasts",
  },
})
```

### Lightline (Vim)

```vim
let g:lightline = {
      \ 'colorscheme': 'railscasts',
      \ }
```

## Supported Plugins

**Neovim**: Treesitter, LSP Semantic Tokens, Diagnostics, Telescope, FzfLua, GitSigns, blink.cmp, nvim-cmp, mini.nvim, WhichKey, Lazy.nvim, Oil.nvim, Trouble.nvim, Neo-tree, NvimTree, IndentBlankline (v2 & v3), Flash, Leap, Snacks.nvim, Noice, nvim-notify, RenderMarkdown, TreesitterContext, Navic, nvim-dap & dap-ui, Mason, Alpha, Dashboard, Lualine.

**Vim**: GitGutter, vim-signify, ALE, CoC, NERDTree, Lightline.

## Palette

| Role | Hex | Usage |
| :--- | :--- | :--- |
| `background` | `#121212` | Primary editor background |
| `dark_background` | `#0D0D0D` | Floats, sidebars, statusline, dimmed windows |
| `darker_background` | `#080808` | Deep frame, inactive statusline, tabline fill |
| `lighter_background` | `#1C1C1C` | CursorLine, ColorColumn, active tab |
| `selection` | `#5F5F87` | Visual selection, PmenuSel, MatchParen |
| `foreground` | `#E4E4E4` | Primary text, identifiers, variables |
| `light_foreground` | `#D0D0D0` | Operators, brackets, secondary UI |
| `dark_foreground` | `#A8A8A8` | Delimiters, inactive UI, subtle metadata |
| `bright_foreground` | `#FFFFFF` | Emphasized text, selection foreground |
| `muted` | `#AF875F` | Comments, docstrings, blockquotes |
| `accent` / `yellow` | `#FFC66D` | Functions, methods, titles, warnings, focus accent |
| `bright_yellow` | `#FFDF5F` | Builtin variables (`self`/`this`), search matches |
| `orange` | `#CC7833` | Keywords, statements, control flow |
| `preproc` | `#FF8700` | Preprocessor directives, macros, attributes |
| `red` | `#DF5F5F` | Types, classes, modules, errors, deletions |
| `green` | `#87AF5F` | Strings, numbers, directories, diff additions |
| `special` | `#5FAF5F` | Escape sequences, regexes, string interpolation |
| `blue` | `#6D9CBE` | Constants, booleans, Ruby symbols, info |
| `cyan` | `#5FAFAF` | URLs, links, terminal cyan |
| `bright_green` | `#87D7AF` | Hints, characters, Python doctest values |
| `magenta` | `#B6B3EB` | Visual mode badge, diff index, accents |
| `bright_magenta` | `#DFDFFF` | Instance variables, fields, parameters, properties |
| `brown` | `#876A4E` | Subtle borders, scrollbars, markdown hashes |

## Testing

Run the headless Neovim and Vim verification suite:

```bash
./tests/run.sh
```

The test suite verifies loading, WCAG AA contrast ratios, user options, terminal ANSI colors, Lualine/Lightline themes, and exact palette parity between Lua and Vimscript.

## License

[MIT](LICENSE)
