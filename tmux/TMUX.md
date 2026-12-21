# Tmux

## Set up

### Requirements

- No requirements

### Installation

- Install by `dnf install tmux`

### Configuration

- Link the actual configuration file to the target path:
    `mkdir -p ~/.config/tmux`
    `ln -s --backup "$PWD/tmux/tmux.conf" ~/.config/tmux/tmux.conf` (run command from `./dotfiles`)
