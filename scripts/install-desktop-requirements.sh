#!/usr/bin/env bash

set -e
sudo pacman -Syu

sudo pacman -S --needed \
  hyprland \
  xdg-desktop-portal-hyprland \
  ghostty \
  firefox \
  slurp \
  grim \
  ttf-meslo-nerd \
  ttf-font-awesome

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
gtk_settings="${XDG_CONFIG_HOME:-$HOME/.config}/gtk-3.0/settings.ini"
source_settings="$repo_dir/.config/gtk-3.0/settings.ini"

if [[ ! -e "$gtk_settings" && ! -L "$gtk_settings" ]]; then
  mkdir -p "$(dirname "$gtk_settings")"
  ln -s "$source_settings" "$gtk_settings"
elif [[ ! "$gtk_settings" -ef "$source_settings" ]]; then
  echo "Keeping existing $gtk_settings. Check it for conflicting theme settings." >&2
fi

gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

if systemctl --user is-active --quiet xdg-desktop-portal-gtk.service; then
  systemctl --user try-restart xdg-desktop-portal-gtk.service
fi
