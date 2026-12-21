# Starship

- Found [here](https://starship.rs/)

## Set up

### Requirements

- Needs `JetBrainsMono Nerd Font` installed. Verify with `fc-list : family | grep -i "JetBrainsMono Nerd"`

### Installation

1. Install:
    `dnf copr enable atim/starship`
    `dnf install starship`
2. Check via `which starship`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s --backup "$PWD/starship/starship.toml" ~/.config/starship.toml` (run command from `./dotfiles`)
