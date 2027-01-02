#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

# shellcheck source=/dev/null
source "$(dirname "$0")/../shared/packages.sh"
# shellcheck source=/dev/null
source "$(dirname "$0")/../shared/flatpaks.sh"

for package in "${SYSTEM_PACKAGES[@]}" "${ENHANCEMENT_PACKAGES[@]}"; do
	rpm -q "$package" >/dev/null || {
		echo "Missing package: $package... Exiting"
		exit 1
	}
done

echo "All required packages present."

test -f /etc/greetd/config.toml
test -f /var/lib/noctalia-greeter/greeter.toml
test -f /etc/skel/.zshrc
test -f /etc/profile.d/defaults.sh
test -f /etc/zshrc.d/plugins.zsh
test -f /etc/profile.d/defaults.d/aliases.sh
test -f /etc/profile.d/defaults.d/hooks.sh
grep -q "zshrc.d/plugins.zsh" /etc/skel/.zshrc
test -f /etc/skel/.config/sheldon/plugins.toml
grep -q 'sheldon source' /etc/zshrc.d/plugins.zsh
grep -q "sheldon completions --shell \"\${SHELL_NAME}\"" /etc/profile.d/defaults.d/hooks.sh
test -f /usr/share/homebrew.tar.zst
grep -q "home/linuxbrew/.linuxbrew/bin/brew" < <(tar --zstd -tf /usr/share/homebrew.tar.zst)
test ! -f /usr/share/ublue-os/Brewfile
test ! -f /usr/lib/systemd/user/brew-bundle.service
test -f /etc/skel/.config/umbriel/config.toml
test -x /usr/libexec/gtk3-theme-sync
test "$(gsettings get org.gnome.desktop.interface gtk-theme)" = "'adw-gtk3'"
test "$(gsettings get org.gnome.desktop.interface color-scheme)" = "'prefer-dark'"
test -f /etc/flatpak/installations.d/builtin.conf
test -f /usr/share/flatpak/remotes.d/flathub.flatpakrepo
baked_apps="$(flatpak list --installation=builtin --app --columns=application)"
for app in "${FLATPAK_APPS[@]}"; do
	grep -qx "$app" <<<"${baked_apps}"
done
if systemctl is-enabled flatpak-preinstall.service >/dev/null 2>&1; then
	echo "flatpak-preinstall.service must stay disabled (apps are baked into the image)"
	exit 1
fi
if ! systemctl is-enabled brew-setup.service >/dev/null 2>&1; then
	echo "brew-setup.service must stay enabled (brew kept as an optional CLI installer)"
	exit 1
fi

echo "All main image smoke tests passed."

echo "::endgroup::"
