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
	qt6ct
	umbriel-nightly
	xdg-desktop-portal-umbriel-nightly
	ghostty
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
test -f /etc/flatpak/installations.d/manganite.conf
test -f /usr/share/flatpak/remotes.d/flathub.flatpakrepo
test -d /usr/share/flatpak/installations/manganite/app/org.mozilla.firefox
baked_apps="$(flatpak list --installation=manganite --app --columns=application)"
grep -qx org.mozilla.firefox <<<"${baked_apps}"
grep -qx io.github.kolunmi.Bazaar <<<"${baked_apps}"
if systemctl is-enabled flatpak-preinstall.service >/dev/null 2>&1; then
	echo "flatpak-preinstall.service must stay disabled (apps are baked into the image)"
	exit 1
fi

echo "All main image smoke tests passed."

echo "::endgroup::"
