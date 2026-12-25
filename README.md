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

## Dark theme

GTK 3 uses the built-in Adwaita dark variant. GTK 4 and Libadwaita follow the desktop color preference. Run these commands from the repository root in your desktop session. Back up any existing GTK 3 settings before creating the link.

```sh
mkdir -p "$HOME/.config/gtk-3.0"
ln -s "$PWD/.config/gtk-3.0/settings.ini" "$HOME/.config/gtk-3.0/settings.ini"

gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
systemctl --user restart xdg-desktop-portal-gtk
```

Reopen running GTK apps and Firefox to pick up the theme.
