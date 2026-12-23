#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

PACKAGES=(
	adwaita-fonts-all
	adw-gtk3-theme
	bibata-cursor-theme
	dracut-config-generic
	file-roller-nautilus
	ghostty
	ghostty-nautilus
	git
	greetd
	i2c-tools
	luciole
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
	podman
	polkit
	qt6ct
	sushi
	starship
	umbriel-nightly
	xdg-desktop-portal-umbriel-nightly
	zsh
)

dnf5 -y install "${PACKAGES[@]}"

mkdir -p /boot/efi
cp -Rd --preserve=all /usr/lib/efi/*/*/EFI /boot/efi 2>/dev/null || true

mkdir -p /etc/skel/.config
rm -rf /var/roothome/.cache

echo "::endgroup::"
