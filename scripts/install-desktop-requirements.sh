#!/usr/bin/env bash

source "$(dirname "$0")/utils.sh"


DESKTOP_PACKAGES=(
	hyprland
	foot
	ttf-meslo-nerd
	ttf-font-awesome
	noto-fonts
	noto-fonts-cjk
	noto-fonts-emoji
	noto-fonts-extra
	xdg-desktop-portal-hyprland
	xdg-desktop-portal-gtk
	adw-gtk-theme
	qt5-wayland
	qt6-wayland
	qt5ct
	qt6ct
	hyprlauncher
	hyprpaper
	grim
	slurp
	wl-clipboard
)

check_distro "Arch CachyOS"
install_packages "Arch CachyOS" "sudo pacman -Syu --noconfirm" "sudo pacman -S --needed --noconfirm ${DESKTOP_PACKAGES[*]}"
