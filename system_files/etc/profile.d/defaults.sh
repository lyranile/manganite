# shellcheck shell=bash

# Path
case ":${PATH}:" in
*":${HOME}/.local/bin:"*) ;;
*) PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}" ;;
esac
export PATH

# XDG
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"

# Brew
BREW_PREFIX="${BREW_PREFIX:-/home/linuxbrew/.linuxbrew}"
if [ -z "${HOMEBREW_PREFIX:-}" ] && [ -d "${BREW_PREFIX}" ] && [ -x "${BREW_PREFIX}/bin/brew" ]; then
	eval "$("${BREW_PREFIX}/bin/brew" shellenv | grep -v '^export PATH=')" || true
	export HOMEBREW_PREFIX="${HOMEBREW_PREFIX:-${BREW_PREFIX}}"
	case ":${PATH}:" in
	*":${BREW_PREFIX}/bin:"*) ;;
	*) PATH="${PATH}:${BREW_PREFIX}/bin:${BREW_PREFIX}/sbin" ;;
	esac
fi
export BREW_PREFIX PATH

# Editor
if [ "$(command -v micro)" ]; then
	export EDITOR="${EDITOR:-micro}"
	export VISUAL="${VISUAL:-${EDITOR}}"
fi

SHELL_NAME="$(basename "$(readlink /proc/$$/exe 2>/dev/null)" 2>/dev/null)"
if [ "${SHELL_NAME}" = zsh ] && ! command -v compdef >/dev/null 2>&1; then
	autoload -Uz compinit
	compinit -i
fi

if [ -f /etc/profile.d/defaults.d/shells.sh ]; then
	# shellcheck source=/dev/null
	. /etc/profile.d/defaults.d/shells.sh
fi
