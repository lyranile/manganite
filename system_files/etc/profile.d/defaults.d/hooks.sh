# shellcheck shell=bash

if [ "${SHELL_NAME}" = zsh ] && ! command -v compdef >/dev/null 2>&1; then
	# shellcheck disable=SC2317
	return 0 2>/dev/null || exit 0
fi

# Starship
if [ "$(command -v starship)" ]; then
	eval "$(starship init "${SHELL_NAME}")"
	eval "$(starship completions "${SHELL_NAME}")"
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
