# SSH

## Set up ssh-key-based authentication to github

1. Create ssh-key:
    `ssh-keygen -t ed25519 -C "git@github.com:KuolReechMony" -f ~/.ssh/id_ed25519_github`
2. Paste contents of `./config` to the end of `~/.ssh/config`
3. Add contents of `~/.ssh/id_ed25519_github.pub` to `Github`:
    `Settings > SSH and GPG keys > SSH keys > New SSH Key`
    `Key type = Authentication Key`
