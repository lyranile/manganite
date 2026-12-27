# shellcheck shell=bash

# Shells
case "${SHELL_NAME}" in
bash | zsh | fish)
	# shellcheck source=/dev/null
	. /etc/profile.d/defaults.d/aliases.sh
	# shellcheck source=/dev/null
	. /etc/profile.d/defaults.d/hooks.sh
	;;
esac
