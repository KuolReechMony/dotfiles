# DMS (Dux Modular Shell)

## Set up

### Requirements

- Needs `niri` installed. Check with `niri --version`

### Installation

- Installed with:
    `dnf copr enable duxlabs/dms`
    `dnf install dms xwayland-satellite wl-clipboard`

## Configuration

- Run setup with: `dms setup`
- Check setup with: `dms doctor`
- Enable startup behavior with: `systemctl --user add-wants niri.service dms`
