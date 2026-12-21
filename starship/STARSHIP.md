# Starship

- Found [here](https://starship.rs/)

## Set up

### Requirements

- Needs `JetBrainsMono Nerd Font` installed. Verify with `fc-match "JetBrainsMono Nerd"`

### Installation

1. Install:
    `dnf copr enable atim/starship`
    `dnf install starship`
2. Check via `which starship`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s "$PWD/starship/starship.toml" ~/.config/starship.toml` (run command from `./dotfiles`)
