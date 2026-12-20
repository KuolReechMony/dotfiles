# Neovim config

## Requirements

1. nvim versions
    - `vim.lsp.enable` (v0.11+)
    - `vim.pack` (v0.12+)
2. system packages: `gcc`, `g++`, `git`, `ripgrep`, `tree-sitter-cli`
    - Install via `dnf install gcc g++ git ripgrep tree-sitter-cli`
3. lsp
    - `rust-analyzer` installed via `rustup component add rust-analyzer`
4. Nerd fonts
    - Recommended `JetBrainsMono`. More info [here](../nerd-fonts/README.md)

## Installation
- Available via `dnf install neovim`
- Link the config file to the target location:
    `ln -s ./dotfiles/nvim/ ~/.config/nvim`
