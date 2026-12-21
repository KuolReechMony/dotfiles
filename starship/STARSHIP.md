# Starship

- Found [here](https://starship.rs/)

## Set up

### Requirements

- Needs `rust` and `cargo`. Installation [here](../.cargo/CARGO.md) and verify with `rustc --version && cargo --version`

### Installation

1. Install via `cargo install starship --locked` which puts it in `~/.cargo/bin`
2. Check via `which starship`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s  "$PWD/starship/starship.toml" ~/.config/starship.toml`
