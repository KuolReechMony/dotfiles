# Rust & Cargo

## Set up

### Installation

- Install instructions [here](https://rust-lang.org/tools/install)
- Check installations:
    1. rustup: `rustup --version`
    2. cargo: `cargo --version`
    3. rustc: `rustc --version`
- Need to install `sccache` via `dnf install sccache`

### Configuration

- Link the actual configuration file to the target location:
    `ln -s --backup "$PWD/.cargo/config.toml" ~/.cargo/config.toml` (run command from `./dotfiles`)
