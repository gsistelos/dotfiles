# dotfiles

## Required packages

**Required for CLI**:

```sh
./scripts/install-cli-requirements.sh
```

**Required for desktop**:

```sh
./scripts/install-desktop-requirements.sh
```

## Dark theme:

```sh
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark" # for GTK4 apps
gsettings set org.gnome.desktop.interface gtk-theme "adw-gtk3" # for GTK3 apps
```
