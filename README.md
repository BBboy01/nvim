![Neovim dashboard](docs/screenshots/dashboard.png)

# Neovim setup

## Requirements

- [Neovim](https://neovim.io/) >= **0.13**. This configuration tracks the [latest stable release](https://github.com/neovim/neovim/releases/latest); older releases are not supported. Plugins are managed with [lazy.nvim](https://github.com/folke/lazy.nvim).
- [lazygit](https://github.com/jesseduffield/lazygit)
- [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter) >= **0.26.1** and a **C compiler** to build parsers
- Dependencies for [fzf-lua](https://github.com/ibhagwan/fzf-lua):
  - [fzf](https://github.com/junegunn/fzf): fuzzy selection
  - [ripgrep](https://github.com/BurntSushi/ripgrep): live grep
  - [fd](https://github.com/sharkdp/fd): find files
  - A terminal with Kitty graphics support for [native image previews](https://neovim.io/doc/user/lua/#vim.ui.img). PNG files display directly. [ImageMagick](https://imagemagick.org/) converts JPEG, GIF (first frame), and WebP to PNG.

## Editing behavior

- External changes to loaded files are detected by Neovim's native file watchers and automatically reloaded when the buffer has no unsaved changes. Local unsaved edits are not overwritten; no focus change or manual `:checktime` is needed.
- Yanked text and text pasted with `p` / `P` briefly use the `IncSearch` highlight for 150 ms, via `TextYankPost`, `TextPutPost`, and `vim.hl.hl_op()`.
- In Normal mode, `,` repeats the last cursor motion, including Treewalker moves. This replaces the default behavior of repeating the last `f`, `t`, `F`, or `T` motion in the opposite direction.
