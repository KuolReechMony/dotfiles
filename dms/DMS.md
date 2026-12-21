# DMS (Dux Modular Shell)

## Set up

### Requirements

- Needs `niri` installed. Check with `niri --version`

### Installation

- Installed with `dnf install dms xwayland-satellite wl-clipboard`

## Configuration

- Run setup with: `dms setup`
- Check setup with: `dms doctor`
- Link the actual configuration file to the target location with:
    `ln -s --backup "$PWD/dotfiles/kitty/kitty.conf" ~/.config/kitty/kitty.conf`
