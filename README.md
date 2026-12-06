# Vim Railscasts Colorscheme

A dark Vim and Neovim colorscheme based on the classic RailsCasts TextMate theme, with support for GUI/truecolor (`termguicolors`), 256-color terminals, Neovim LSP diagnostics, Treesitter, and built-in `:terminal` ANSI colors.

## Installation

### lazy.nvim (Neovim)

```lua
{
  "jpo/vim-railscasts-theme",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("railscasts")
  end,
}
```

### vim-plug (Vim / Neovim)

```vim
Plug 'jpo/vim-railscasts-theme'
```

### Native Packages (Vim 8+ / Neovim)

```sh
# Vim
git clone https://github.com/jpo/vim-railscasts-theme.git \
  ~/.vim/pack/themes/start/vim-railscasts-theme

# Neovim
git clone https://github.com/jpo/vim-railscasts-theme.git \
  ~/.local/share/nvim/site/pack/themes/start/vim-railscasts-theme
```

### Manually

Copy `colors/railscasts.vim` into:

- `~/.vim/colors/` (Vim on Unix/macOS)
- `~/vimfiles/colors/` (Vim on Windows)
- `~/.config/nvim/colors/` (Neovim)

## Usage

Add the following to your `~/.vimrc`:

```vim
syntax on
set background=dark
if has('termguicolors')
  set termguicolors
endif
colorscheme railscasts
```

Or in Neovim (`init.lua`):

```lua
vim.opt.termguicolors = true
vim.cmd.colorscheme("railscasts")
```

For 256-color terminals without truecolor support, omit `termguicolors` and ensure your terminal reports 256 colors (`set t_Co=256` if needed).

## Screenshots

### GUI

![GUI screenshot](screenshot_gui.jpg)

### Terminal (256 colors)

![256-color terminal screenshot](screenshot_256.jpg)

## License

[MIT](LICENSE)
