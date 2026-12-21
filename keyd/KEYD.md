# Keyd

- Found [here](https://github.com/rvaiya/keyd)

## Set up

### Installation

- Build from source. (It's a daemon and runs with `root` permissions). More info [here](https://github.com/rvaiya/keyd#from-source)
- Alternative, use `Fedora copr`. More info [here](https://copr.fedorainfracloud.org/coprs/alternateved/keyd/)

### Configuration

- Check that the binary (`keyd`) has been added to the correct path:
    `which keyd`
- Link the configuration to the target path:
    `mkdir /etc/keyd/` 
    `ln -s --backup "$PWD/dotfiles/keyd/default.conf" /etc/keyd/default.conf`
- Make the `keyd daemon` start on startup:
    `systemctl enable --now keyd`
