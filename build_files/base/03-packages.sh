#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

PACKAGES=(
	adwaita-sans-fonts
	adwaitamono-nerd-fonts
	adw-gtk3-theme
	bibata-cursor-theme
	dracut-config-generic
	file-roller-nautilus
	ghostty
	ghostty-nautilus
	git
	gnome-logs
	gnome-system-monitor
	greetd
	i2c-tools
	micro
	nautilus
	nautilus-extensions
	noctalia
	noctalia-greeter
	os-prober
	papers-nautilus
	papirus-icon-theme
	adwaita-icon-theme
	plymouth
	polkit
	starship
	sushi
	umbriel-nightly
	xdg-desktop-portal-umbriel-nightly
	zsh
)

dnf5 -y install "${PACKAGES[@]}"

mkdir -p /boot/efi
cp -Ra /usr/lib/efi/*/*/EFI /boot/efi 2>/dev/null || true

mkdir -p /etc/skel/.config
rm -rf /var/roothome/.cache

echo "::endgroup::"
