#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail
INSTALLATION=manganite

flatpak remote-add --installation="${INSTALLATION}" --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

APPS=(
	com.github.tchx84.Flatseal
	dev.zed.Zed
	io.github.kolunmi.Bazaar
	net.nokyan.Resources
	net.waterfox.waterfox
	org.gnome.baobab
	org.gnome.Calculator
	org.gnome.Characters
	org.gnome.clocks
	org.gnome.Decibels
	org.gnome.Logs
	org.gnome.Loupe
	org.gnome.Papers
	org.gnome.Showtime
	org.gnome.Snapshot
	org.mozilla.firefox
)

flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub "${APPS[@]}"

flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub \
	org.gtk.Gtk3theme.Adwaita-dark//3.22 \
	org.gtk.Gtk3theme.adw-gtk3//3.22 \
	org.gtk.Gtk3theme.adw-gtk3-dark//3.22

install -Dm0644 /usr/share/manganite/flatpak-overrides/global "/usr/share/flatpak/installations/${INSTALLATION}/overrides/global"
install -Dm0644 /usr/share/manganite/flatpak-overrides/org.mozilla.firefox "/usr/share/flatpak/installations/${INSTALLATION}/overrides/org.mozilla.firefox"

echo "::endgroup::"
