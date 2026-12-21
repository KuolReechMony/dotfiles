# Shells

## Set up

### Requirements

- Need `zoxide` and `starship` installed. Verify with `zoxide --version && starship --version`

### Installation

- Installed via `dnf install fish`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s --backup "$PWD/dotfiles/shells/bash/.bashrc" ~/.bashrc`
    `mkdir -p ~/.config/fish/`
    `ln -s --backup "$PWD/dotfiles/shells/fish/config.fish" ~/.config/fish/config.fish`
- For `fish`, verify the theme by:
    `fish_config theme list`
