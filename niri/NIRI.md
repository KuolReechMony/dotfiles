# Niri

## Set up

### Requirements

- Install via `dnf install niri`
- More [here](https://github.com/niri-wm/niri/wiki/Getting-Started)

### Configuration

- `ln -s ./dotfiles/niri/config.kdl ~/.config/niri/config.kdl`

### Clean up

- Remove the default bar (`waybar`).
    1. Run the command `grep -rn waybar ~/.config/niri`.
       Look if you can spot the snippet `spawn-at-startup` in the command output for the file `./config/niri/config.kdl`.
       Ignore the backup files
    2. `pkill waybar` stops the service
    3. `dnf remove waybar` uninstalls it

