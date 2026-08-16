#!/usr/bin/env bash

source "$(dirname "$0")/utils.sh"


install_zsh_plugins() {
	log_info "Installing zsh plugins..."

	if [ ! -d "$HOME/.oh-my-zsh" ]; then
		local install_script
		install_script="$(mktemp)"
		if ! curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh -o "$install_script"; then
			log_fatal "Failed to download oh-my-zsh installer to $install_script"
		fi

		if ! sh "$install_script" --unattended --keep-zshrc; then
			log_fatal "Failed to install oh-my-zsh to $install_script"
		fi
		rm -f "$install_script"
	else
		log_info "oh-my-zsh already installed, skipping..."
	fi

	ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

	ZSH_AUTOSUGGESTIONS="$ZSH_CUSTOM/plugins/zsh-autosuggestions"
	if [ ! -d "$ZSH_AUTOSUGGESTIONS" ] && ! git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions "$ZSH_AUTOSUGGESTIONS"; then
		log_fatal "Failed to install zsh-autosuggestions to $ZSH_AUTOSUGGESTIONS"
	fi

	ZSH_SYNTAX_HIGHLIGHTING="$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
	if [ ! -d "$ZSH_SYNTAX_HIGHLIGHTING" ] && ! git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_SYNTAX_HIGHLIGHTING"; then
		log_fatal "Failed to install zsh-syntax-highlighting to $ZSH_SYNTAX_HIGHLIGHTING"
	fi
}


install_neovim() {
	log_info "Installing neovim..."

	if ! command -v nvim >/dev/null 2>&1; then
		case " Arch CachyOS " in
			*" $DISTRO "*)
				if ! sudo pacman -S --needed --noconfirm neovim; then
					log_fatal "Failed to install neovim"
				fi
				;;
		esac

		case " Debian Ubuntu " in
			*" $DISTRO "*)
				local app_image="$(mktemp)"

				if ! curl -fL https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage -o "$app_image"; then
					log_fatal "Failed to download neovim to $app_image"
				fi

				if ! chmod +x "$app_image"; then
					log_fatal "Failed to change permissions of $app_image"
				fi

				if ! sudo mv "$app_image" /usr/bin/nvim; then
					log_fatal "Failed to move $app_image to /usr/bin/nvim"
				fi
				;;
		esac
	else
		log_info "neovim already installed, skipping..."
	fi
}


COMMON_PACKAGES=(
	git
	less
	curl
	wget
	unzip
	make
	bash
	zsh
	tmux
	gcc
	clang
	ripgrep
)

ARCH_PACKAGES=(
	base-devel
	fd
	python-virtualenv
	python-pip
)

DEBIAN_PACKAGES=(
	build-essential
	fd-find
	python3-venv
	python3-pip
	pkg-config
	libssl-dev
)

check_distro "Arch CachyOS Debian Ubuntu"
install_packages "Arch CachyOS" "sudo pacman -Syu --noconfirm" "sudo pacman -S --needed --noconfirm ${COMMON_PACKAGES[*]} ${ARCH_PACKAGES[*]}"
install_packages "Debian Ubuntu" "sudo apt update && sudo apt upgrade -y" "sudo apt install -y ${COMMON_PACKAGES[*]} ${DEBIAN_PACKAGES[*]}"
install_zsh_plugins
install_neovim
