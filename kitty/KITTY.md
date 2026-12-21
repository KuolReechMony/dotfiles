# Kitty

## Set up

### Requirements

- Needs the following installed:
    1. `niri`: Installation [here](../niri/NIRI.md) and verify with `niri --version`
    2. `dms`: Installation [here](../dms/DMS.md) and verify with `dms doctor`
    3. `Nerd Fonts`: Installation [here](../nerd-fonts/README.md) and verify with `fc-list : family | grep -i "nerd"`

### Installation

- Link the configuration to the target path:
    `mkdir ~/.config/kitty/`
    `ln -s --backup "$PWD/dotfiles/kitty/kitty.conf" ~/.config/kitty/kitty.conf`
