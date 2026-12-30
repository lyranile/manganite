#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

INSTALLATION=builtin

flatpak remote-add --installation="${INSTALLATION}" --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

APPS=(
	com.github.tchx84.Flatseal
	io.github.kolunmi.Bazaar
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
	org.gnome.TextEditor
	org.mozilla.firefox
)

flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub "${APPS[@]}"

flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub \
	org.gtk.Gtk3theme.adw-gtk3//3.22 \
	org.gtk.Gtk3theme.adw-gtk3-dark//3.22

FILE_CONTEXTS=/etc/selinux/targeted/contexts/files/file_contexts
if [[ -f "${FILE_CONTEXTS}" ]]; then
	printf '/usr/share/flatpak/installations/builtin(/.*)?\t\t\tsystem_u:object_r:usr_t:s0\n' >>"${FILE_CONTEXTS}"
	sefcontext_compile "${FILE_CONTEXTS}" || true
fi

echo "::endgroup::"
