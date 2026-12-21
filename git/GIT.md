# Git

## Set up

### Installation

- Available via `dnf install git`

### Configuration

- Link the actual `gitconfig-personal` by:
    `ln -s --backup "$PWD/git/.gitconfig-personal" ~/.gitconfig-personal` (run command from `./dotfiles`)
- Include your personal `gitconfig` in the global `gitconfig` by:
    `git config --global include.path ~/.gitconfig-personal`
