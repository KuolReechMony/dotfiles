# Shells

## Set up

### Requirements

- Need `tmux`, `zoxide` and `starship` installed. Verify with `tmux --version && zoxide --version && starship --version`

### Installation

- Installed via `dnf install fish`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s --backup "$PWD/shells/bash/.bashrc" ~/.bashrc` (run command from `./dotfiles`)
    `mkdir -p ~/.config/fish/`
    `ln -sT "$PWD/shells/fish" ~/.config/fish` (run command from `./dotfiles`)
- For `fish`, verify the theme by:
    `fish_config theme list`
