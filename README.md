# 🍌🫐 Banana Blueberry

A dark Neovim colorscheme with a deep purple background and vibrant colors. Ported from an iTerm2 theme.

![Neovim](https://img.shields.io/badge/Neovim-0.9%2B-blueviolet?logo=neovim&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

![Banana Blueberry Screenshot](banana-blueberry-image.png)

## Features

- Deep purple-black background with carefully chosen contrast
- Vibrant yet readable syntax colors
- Full Treesitter highlight support
- LSP semantic token support
- Diagnostics with colored virtual text backgrounds
- Plugin support out of the box:
  - [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
  - [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
  - [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
  - [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
  - [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
  - [which-key.nvim](https://github.com/folke/which-key.nvim)
  - [nvim-notify](https://github.com/rcarriga/nvim-notify)
  - [noice.nvim](https://github.com/folke/noice.nvim)
  - [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
  - [mini.indentscope](https://github.com/echasnovski/mini.indentscope)
  - [vim-illuminate](https://github.com/RRethy/vim-illuminate)
  - [lazy.nvim](https://github.com/folke/lazy.nvim)
- Exported palette for use in your own config / plugin highlights
- Terminal colors (all 16 ANSI colors)

## Requirements

- Neovim >= 0.9
- `termguicolors` enabled (set automatically by the theme)

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{ 
    "Nick-Veale/banana-blueberry-nvim-theme",
    name = "banana-blueberry",
    lazy = false,
    priority = 1000,
    config = function()
        vim.cmd.colorscheme("banana-blueberry")
    end
}
```

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  "Nick-Veale/banana-blueberry-nvim-theme",
  config = function()
    vim.cmd.colorscheme("banana-blueberry")
  end,
}
```

### Manual

Clone the repository into your Neovim packages directory:

```bash
git clone https://github.com/Nick-Veale/banana-blueberry-nvim-theme \
  ~/.local/share/nvim/site/pack/plugins/start/banana-blueberry-nvim-theme
```

Then add to your `init.lua`:

```lua
vim.cmd.colorscheme("banana-blueberry")
```

## Usage

### Set as your colorscheme

```lua
vim.cmd.colorscheme("banana-blueberry")
```

### Access the palette

You can access the color palette for use in your own highlights or plugin configs:

```lua
local palette = require("banana-blueberry").palette

-- Example: use palette colors in a custom highlight
vim.api.nvim_set_hl(0, "MyCustomGroup", { fg = palette.cyan, bg = palette.bg_light })
```

### Lualine theme

Banana Blueberry works well with lualine's `auto` theme, which picks up colors from the active colorscheme. No extra config needed — just set your colorscheme before lualine loads.

## Palette

| Color            | Hex       | Usage                     |
|------------------|-----------|---------------------------|
| `bg`             | `#191323` | Background                |
| `fg`             | `#cccccc` | Foreground                |
| `black`          | `#17141f` | ANSI black                |
| `red`            | `#ff6b7f` | Errors, deletions         |
| `green`          | `#00bd9c` | Additions, success        |
| `yellow`         | `#e6c62f` | Warnings, types           |
| `blue`           | `#22e8df` | Functions, links          |
| `magenta`        | `#dc396a` | Keywords, statements      |
| `cyan`           | `#56b6c2` | Properties, info          |
| `white`          | `#f1f1f1` | ANSI white                |
| `bright_black`   | `#495162` | Comments (bright)         |
| `bright_red`     | `#fe9ea1` | Parameters, constants     |
| `bright_green`   | `#98c379` | Strings                   |
| `bright_yellow`  | `#f9e46b` | Search, TODOs             |
| `bright_blue`    | `#91fff4` | Titles, headings          |
| `bright_magenta` | `#da70d6` | Special chars, specials   |
| `bright_cyan`    | `#bcf3ff` | Modules                   |
| `bright_white`   | `#ffffff` | ANSI bright white         |
| `bold`           | `#00bbc3` | Operators, teal accent    |
| `link`           | `#f89233` | Numbers, booleans, URLs   |
| `cursor_bg`      | `#e07d13` | Cursor                    |
| `comment`        | `#695d80` | Comments                  |

## License

[MIT](LICENSE)
