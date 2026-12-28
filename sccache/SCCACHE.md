# Sccache

## Installation
- Install via `dnf install sccache`

## Configuration

- Link the configuration file to target location:
    `mkdir -p ~/.config/sccache`
    `ln -sT "$PWD/sccache/config" ~/.config/sccache/config` 
- Verify using `sccache --show-stats`
