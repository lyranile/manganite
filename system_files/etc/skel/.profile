# ~/.profile: environment shared by every login shell.
#
# Read by sh, bash and zsh (through ~/.zshrc), so it must stay
# POSIX-compatible: no aliases, no prompt, no shell-specific syntax.
# Interactive settings live in ~/.shellrc instead.

# Load once: a login shell may also be loaded again from .zshrc/.bashrc.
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

# Qt theme (qt6ct is installed by the distro)
export QT_QPA_PLATFORMTHEME="${QT_QPA_PLATFORMTHEME:-qt6ct}"

# Homebrew (optional)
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

# Editor (micro ships with the distro)
if command -v micro >/dev/null 2>&1; then
	export EDITOR="${EDITOR:-micro}"
	export VISUAL="${VISUAL:-${EDITOR}}"
fi
