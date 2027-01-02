# Canonical dnf package lists, sourced by 03-packages.sh (installs them)
# and 09-tests.sh (asserts they are present). Not executed directly.
# shellcheck shell=bash
# shellcheck disable=SC2034

SYSTEM_PACKAGES=(
	dracut-config-generic
	file-roller-nautilus
	ghostty
	ghostty-nautilus
	git
	gnome-logs
	gnome-system-monitor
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
	plymouth
	polkit
	sushi
	starship
	umbriel-nightly
	xdg-desktop-portal-umbriel-nightly
	systemd
	pipewire
	wireplumber
	zsh
)

ENHANCEMENT_PACKAGES=(
	adwaita-fonts-all
	adwaita-icon-theme
	adw-gtk3-theme
	bat
	bibata-cursor-theme
	bottom
	cava
	duf
	eza
	fastfetch
	fd-find
	fzf
	papirus-icon-theme
	rclone
	ripgrep
	sheldon
	trash-cli
	zoxide
)
