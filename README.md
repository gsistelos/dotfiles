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

Run the desktop installer as your regular user. It uses sudo for package installation, then sets Adwaita and the desktop dark preference for your account. It links the GTK 3 settings if the file is missing and restarts the GTK portal only if it is running.

If you already have a GTK 3 settings file, compare it with [the repository settings](.config/gtk-3.0/settings.ini). Reopen Firefox and other running GTK apps if the theme hasn't changed.
