#!/usr/bin/env bash
set -e

sudo pacman -S --needed       \
  hyprland                    \
  hyprpaper                   \
  xdg-desktop-portal-hyprland \
  ghostty                     \
  firefox                     \
  slurp                       \
  grim                        \
  ttf-meslo-nerd              \
  ttf-font-awesome

gsettings set org.gnome.desktop.interface gtk-theme    'Adwaita'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
