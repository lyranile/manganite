# Once
if [ -n "${_PROFILE_LOADED:-}" ]; then
	return 0
fi
_PROFILE_LOADED=1

# Path
case ":${PATH}:" in
	*":${HOME}/.local/bin:"*) ;;
	*) PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}" ;;
esac
export PATH

# XDG
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"

# Qt
export QT_QPA_PLATFORMTHEME="${QT_QPA_PLATFORMTHEME:-qt6ct}"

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
