#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

IMPORTANT_PACKAGES=(
	systemd
	pipewire
	wireplumber
	greetd
	noctalia
	noctalia-greeter
	adw-gtk3-theme
	umbriel-nightly
	xdg-desktop-portal-umbriel-nightly
	ghostty
	gnome-system-monitor
	nautilus
	zsh
)

for package in "${IMPORTANT_PACKAGES[@]}"; do
	rpm -q "$package" >/dev/null || {
		echo "Missing package: $package... Exiting"
		exit 1
	}
done

echo "All required packages present."

test -f /etc/greetd/config.toml
test -f /var/lib/noctalia-greeter/greeter.toml
test -f /etc/skel/.profile
test -f /etc/skel/.zshrc
test -f /etc/skel/.bash_profile
test -f /etc/profile.d/defaults.sh
test -f /etc/zshrc.d/plugins.zsh
test -f /etc/profile.d/defaults.d/aliases.sh
test -f /etc/profile.d/defaults.d/shells.sh
test -f /etc/profile.d/defaults.d/hooks.sh
grep -q "zshrc.d/plugins.zsh" /etc/skel/.zshrc
test -f /usr/share/homebrew.tar.zst
test -f /etc/skel/.config/umbriel/config.toml
test -x /usr/libexec/gtk3-theme-sync
test "$(gsettings get org.gnome.desktop.interface gtk-theme)" = "'adw-gtk3'"
test "$(gsettings get org.gnome.desktop.interface color-scheme)" = "'prefer-dark'"
test -f /etc/flatpak/installations.d/builtin.conf
test -f /usr/share/flatpak/remotes.d/flathub.flatpakrepo
test -d /usr/share/flatpak/installations/builtin/app/org.mozilla.firefox
baked_apps="$(flatpak list --installation=builtin --app --columns=application)"
grep -qx org.mozilla.firefox <<<"${baked_apps}"
grep -qx io.github.kolunmi.Bazaar <<<"${baked_apps}"
if systemctl is-enabled flatpak-preinstall.service >/dev/null 2>&1; then
	echo "flatpak-preinstall.service must stay disabled (apps are baked into the image)"
	exit 1
fi

echo "All main image smoke tests passed."

echo "::endgroup::"
