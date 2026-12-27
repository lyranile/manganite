#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

systemd-sysusers

for shell in /usr/bin/zsh /bin/zsh; do
	echo "$shell" >>/etc/shells
done

usermod -s /usr/bin/zsh root
mkdir -p /etc/default
touch /etc/default/useradd
if grep -q '^SHELL=' /etc/default/useradd; then
	sed -i 's|^SHELL=.*|SHELL=/usr/bin/zsh|' /etc/default/useradd
else
	echo 'SHELL=/usr/bin/zsh' >>/etc/default/useradd
fi

while IFS=: read -r name _ uid _ _ _ shell; do
	case "$shell" in
	/bin/sh | /bin/bash | /usr/bin/sh | /usr/bin/bash)
		if { [ "$uid" -ge 1000 ] && [ "$uid" -lt 60000 ]; } || [ "$name" = "root" ]; then
			usermod -s /usr/bin/zsh "$name"
		fi
		;;
	esac
done </etc/passwd

echo "::endgroup::"
