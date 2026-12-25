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

Run from the repository root in your desktop session. Back up any existing files at the link destinations first. The GTK 3 theme file maps Adwaita-dark to GTK’s built-in dark stylesheet for apps and file dialogs.

```sh
for file in .config/gtk-3.0/settings.ini .config/gtk-4.0/settings.ini .local/share/themes/Adwaita-dark/gtk-3.0/gtk.css; do
  mkdir -p "$HOME/$(dirname "$file")"
  ln -s "$PWD/$file" "$HOME/$file"
done

gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'
systemctl --user restart xdg-desktop-portal-gtk
```

Reopen running GTK apps and Firefox to pick up the theme.
