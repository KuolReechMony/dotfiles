# Starship

- Found [here](https://starship.rs/)

## Set up

### Requirements

- Needs `JetBrains Mono Nerd Font` installed. Verify with `fc-match "JetBrains Mono"`

### Installation

1. Install:
    `dnf copr enable atim/starship`
    `dnf install starship`
2. Check via `which starship`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s  "$PWD/dotfiles/starship/starship.toml" ~/.config/starship.toml`
