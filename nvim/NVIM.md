# Neovim

## Set up

### Requirements

1. nvim versions
    - `vim.lsp.enable` (v0.11+)
    - `vim.pack` (v0.12+)
2. system packages: `gcc`, `g++`, `git`, `ripgrep`, `tree-sitter-cli`, `wl-clipboard`
    - Install via `dnf install gcc gcc-c++ git ripgrep tree-sitter-cli wl-clipboard`
3. lsp
    - `rust-analyzer` installed via `rustup component add rust-analyzer`
4. Nerd fonts
    - Recommended `JetBrainsMono`. More info [here](../nerd-fonts/README.md)

### Installation
- Available via `dnf install neovim`

### Configuration

- Link the configuration file to the target location:
    `ln -sT --backup "$PWD/nvim" ~/.config/nvim` (run command from `./dotfiles`)

## Usage

- The key bindings are defined [here](./KEYBINDS.md)
