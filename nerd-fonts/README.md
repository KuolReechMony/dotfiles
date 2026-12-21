# Nerd Fonts

- [Nerd fonts website](https://www.nerdfonts.com/)
- [Official JetBrains Mono README](./JetbrainsMono-README.md)

## Set up

### Requirements

- Download and extract the font files to `./dotfiles/nerd-fonts/JetBrainsMono/`

### Installation

- Copy all the font files to system fonts directory:
    `mkdir -p ~/.local/share/fonts`
    `cp ./dotfiles/nerd-fonts/JetBrainsMono/*.ttf ~/.local/share/fonts/.`
- Refresh fonts cache:
    `fc-cache -f`
