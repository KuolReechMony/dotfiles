# Git

## Set up

### Installation

- Available via `dnf install git`

### Configuration

- Link the actual `gitconfig-personal` by:
    `ln -s --backup "$PWD/dotfiles/git/.gitconfig-personal" ~/.gitconfig-personal`
- Include your personal `gitconfig` in the global `gitconfig` by:
    `git config --global include.path ~/.gitconfig-personal`
