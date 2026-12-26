# shellcheck shell=bash
# Manganite shell setup (canonical, system-wide).
#
# Sourced by /etc/profile (login shells; zsh login reaches it via
# /etc/zprofile -> /etc/profile) and by /etc/bashrc (non-login bash).
# Lives here, not in ~/.profile, so image upgrades update it for all
# users without touching $HOME. Keep POSIX-sh compatible: shells that
# source this file include sh, bash and zsh (under `emulate ksh`).

# Load guard: several of the paths above may source this file within a
# single shell (e.g. /etc/profile then ~/.profile shim); run the
# additions below only once per shell. Deliberately not exported, so
# subshells still load it. The env section above the additions is
# idempotent (PATH guards, :- defaults) and may run twice; the guard
# variable is only set once the additions have run (see zsh deferral).
if [ -n "${_MANGANITE_PROFILE_LOADED:-}" ]; then
	# shellcheck disable=SC2317 # return fails if executed instead of sourced
	return 0 2>/dev/null || exit 0
fi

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

# Shell
if [ -n "${ZSH_VERSION:-}" ]; then
	SHELL_NAME=zsh
elif [ -n "${BASH_VERSION:-}" ]; then
	SHELL_NAME=bash
elif [ -n "${FISH_VERSION:-}" ]; then
	SHELL_NAME=fish
else
	SHELL_NAME="${SHELL##*/}"
fi

# Zsh additions (tool init/completions below) need compinit's compdef.
# When sourced early via /etc/zprofile -> /etc/profile (ksh emulation,
# before compinit), apply only the env above and defer: the global
# zshrc stage (/etc/zsh/zshrc.d/manganite.zsh, after compinit)
# re-sources this file to run the additions in a normal zsh context.
if [ "${SHELL_NAME}" = zsh ] && ! command -v compdef >/dev/null 2>&1; then
	# shellcheck disable=SC2317 # return fails if executed instead of sourced
	return 0 2>/dev/null || exit 0
fi
_MANGANITE_PROFILE_LOADED=1

# Additions
case "${SHELL_NAME}" in
bash | zsh | fish)
	# Starship (skip init if a global rc file, e.g. /etc/zsh/zshrc, did it)
	if [ "$(command -v starship)" ]; then
		if [ -z "${STARSHIP_SHELL:-}" ]; then
			eval "$(starship init "${SHELL_NAME}")"
		fi
		eval "$(starship completions "${SHELL_NAME}")"
	fi

	# Prompt
	if [ "$(command -v oh-my-posh)" ]; then
		eval "$(oh-my-posh init "${SHELL_NAME}")"
	fi

	# Zoxide
	if [ "$(command -v zoxide)" ]; then
		eval "$(zoxide init "${SHELL_NAME}")"
		alias cd='z'
	fi

	# Direnv
	if [ "$(command -v direnv)" ]; then
		eval "$(direnv hook "${SHELL_NAME}")"
	fi

	# Fzf
	if [ "$(command -v fzf)" ] && [ -t 0 ]; then
		eval "$(fzf --"${SHELL_NAME}")"
	fi

	# Atuin
	if [ "$(command -v atuin)" ]; then
		eval "$(atuin init "${SHELL_NAME}")"
	fi

	# Mise
	if [ "$(command -v mise)" ]; then
		eval "$(mise activate "${SHELL_NAME}")"
	fi

	# UV
	if [ "$(command -v uv)" ]; then
		eval "$(uv generate-shell-completion "${SHELL_NAME}")"
		eval "$(uvx --generate-shell-completion "${SHELL_NAME}")"
	fi

	# SSH
	if [ "$(command -v ssh-add)" ] && [ -d "${HOME}/.ssh" ] && ! ssh-add -l >/dev/null 2>&1; then
		find "${HOME}/.ssh" -type f -name 'id_*' ! -name '*.pub' -exec ssh-add {} + >/dev/null 2>&1 || true
	fi

	# Editor aliases
	if [ -n "${EDITOR:-}" ]; then
		alias ezsh='$EDITOR ~/.zshrc'
		alias ebash='$EDITOR ~/.bashrc'
		alias eprofile='$EDITOR ~/.profile'
	fi

	# List
	if [ "$(command -v eza)" ]; then
		alias ls='eza --icons=auto --group-directories-first'
		alias l='eza --git-ignore --icons=auto --group-directories-first'
		alias ll='eza --long --all --header --git --time-style=long-iso --icons=auto --group-directories-first'
		alias tree='eza --tree --level=2 --icons=auto --group-directories-first'
	fi

	# Cat
	if [ "$(command -v bat)" ]; then
		alias less='bat'
		alias cat='bat --paging=never'
	fi

	# Node
	if [ "$(command -v pnpm)" ]; then
		alias npm='pnpm'
		alias npx='pnpm exec'
	fi

	# Bottom
	if [ "$(command -v btm)" ]; then
		alias top='btm'
	fi

	# Diff
	if [ "$(command -v delta)" ]; then
		alias diff='delta'
	fi

	# Docker
	if [ "$(command -v podman)" ]; then
		alias docker='podman'
	fi
	if [ "$(command -v podman-compose)" ]; then
		alias docker-compose='podman-compose'
	fi

	# Task
	if [ "$(command -v go-task)" ]; then
		alias task='go-task'
	fi

	# Grep
	if [ "$(command -v ug)" ]; then
		alias grep='ug'
		alias egrep='ug -E'
		alias fgrep='ug -F'
		alias xzgrep='ug -z'
		alias xzegrep='ug -zE'
		alias xzfgrep='ug -zF'
	fi

	# Python
	if [ "$(command -v python3)" ]; then
		alias python='python3'
		alias pip='pip3'
		alias venv='. .venv/bin/activate'
	fi

	# Flatpak
	if [ "$(command -v flatpak)" ]; then
		flatpak_alias() {
			if flatpak info "$2" >/dev/null 2>&1; then
				eval "alias $1='flatpak run $2'"
			fi
		}
		flatpak_alias flatseal com.github.tchx84.Flatseal
		flatpak_alias bazaar io.github.kolunmi.Bazaar
		flatpak_alias resources net.nokyan.Resources
		flatpak_alias waterfox net.waterfox.waterfox
		flatpak_alias baobab org.gnome.baobab
		flatpak_alias calculator org.gnome.Calculator
		flatpak_alias characters org.gnome.Characters
		flatpak_alias clocks org.gnome.clocks
		flatpak_alias decibels org.gnome.Decibels
		flatpak_alias logs org.gnome.Logs
		flatpak_alias loupe org.gnome.Loupe
		flatpak_alias papers org.gnome.Papers
		flatpak_alias showtime org.gnome.Showtime
		flatpak_alias snapshot org.gnome.Snapshot
		unset -f flatpak_alias
	fi
	;;
esac
