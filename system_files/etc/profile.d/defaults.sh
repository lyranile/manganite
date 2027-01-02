# shellcheck shell=bash

case ":${PATH}:" in *":${HOME}/.local/bin:"*) ;; *) PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}" ;; esac
export PATH

# Editor
if [ "$(command -v micro)" ]; then
	export EDITOR="${EDITOR:-micro}"
	export VISUAL="${VISUAL:-${EDITOR}}"
fi

SHELL_NAME="$(basename "$(readlink /proc/$$/exe 2>/dev/null)" 2>/dev/null)"
export SHELL_NAME

case "${SHELL_NAME}" in
bash | zsh | fish)
	# shellcheck source=/dev/null
	. /etc/profile.d/defaults.d/aliases.sh
	# shellcheck source=/dev/null
	. /etc/profile.d/defaults.d/hooks.sh
	;;
esac
