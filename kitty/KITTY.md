# Kitty

## Set up

### Requirements

- Needs the following installed:
    1. `niri`: Installation [here](../niri/NIRI.md) and verify with `niri --version`
    2. `dms`: Installation [here](../dms/DMS.md) and verify with `dms doctor`
    3. `JetBrains Mono Nerd Font`: Installation [here](../nerd-fonts/README.md) and verify with `fc-list : family | grep -i "JetBrainsMono Nerd"`

### Installation

- Installed via `dnf install kitty`

### Configuration
- Link the configuration to the target path:
    `mkdir -p ~/.config/kitty/`
    `ln -s --backup "$PWD/kitty/kitty.conf" ~/.config/kitty/kitty.conf` (run command from `./dotfiles`)

