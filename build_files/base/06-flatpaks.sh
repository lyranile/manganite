#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

INSTALLATION=builtin

retry_installation() {
	for _ in 1 2 3; do
		"$@" && return 0
		sleep 10
	done
	return 1
}

retry_installation flatpak remote-add --installation="${INSTALLATION}" --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

flatpak config --installation="${INSTALLATION}" --set languages "en"

APPS=(
	io.github.kolunmi.Bazaar
	org.gnome.Calculator
	org.gnome.clocks
	org.gnome.Decibels
	org.gnome.Epiphany
	org.gnome.Loupe
	org.gnome.Papers
	org.gnome.Showtime
	org.gnome.Snapshot
	org.gnome.TextEditor
)

retry_installation flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub "${APPS[@]}"

retry_installation flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub \
	org.gtk.Gtk3theme.adw-gtk3//3.22 \
	org.gtk.Gtk3theme.adw-gtk3-dark//3.22

if [[ "${NVIDIA_VARIANT:-none}" == "none" ]]; then
	for id in $(flatpak list --installation="${INSTALLATION}" --runtime --columns=application | grep 'GL\.nvidia-' || true); do
		flatpak uninstall --installation="${INSTALLATION}" -y --noninteractive "${id}" || true
	done
fi

flatpak uninstall --installation="${INSTALLATION}" --unused -y --noninteractive

echo "::endgroup::"
