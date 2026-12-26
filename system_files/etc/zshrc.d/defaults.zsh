# Brew
BREW_PREFIX="${BREW_PREFIX:-/home/linuxbrew/.linuxbrew}"

# History
HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=10000
SAVEHIST=10000

# Options
setopt APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_ALL_DUPS \
	HIST_IGNORE_SPACE HIST_REDUCE_BLANKS AUTO_CD COMPLETE_IN_WORD AUTO_MENU \
	INTERACTIVE_COMMENTS AUTO_PUSHD PUSHD_IGNORE_DUPS CORRECT

# Zinit
ZINIT_HOME="${ZINIT_HOME:-${BREW_PREFIX}/opt/zinit}"
if [ -f "${ZINIT_HOME}/zinit.zsh" ]; then
	source "${ZINIT_HOME}/zinit.zsh"

	zinit wait lucid for \
		OMZL::completion.zsh \
		OMZL::directories.zsh \
		OMZL::history.zsh \
		OMZP::git \
		OMZP::kubectl \
		OMZP::docker-compose \
		OMZP::aws \
		OMZP::terraform \
		OMZP::helm \
		OMZP::kubectx \
		OMZP::command-not-found \
		OMZP::sudo

	zinit ice wait lucid blockf
	zinit light zsh-users/zsh-completions

	zinit ice wait lucid atload'_zsh_autosuggest_start'
	zinit light zsh-users/zsh-autosuggestions

	zinit ice wait lucid atload'bindkey "^[[A" history-substring-search-up; bindkey "^[[B" history-substring-search-down'
	zinit light zsh-users/zsh-history-substring-search

	zinit ice wait lucid
	zinit light zdharma-continuum/fast-syntax-highlighting

	zinit ice wait lucid
	zinit light hlissner/zsh-autopair

	zinit ice wait lucid
	zinit light MichaelAquilina/zsh-you-should-use

	zinit ice wait lucid
	zinit light jirutka/zsh-shift-select
fi

# Completion
fpath+=("$HOME/.zfunc" "${BREW_PREFIX}/share/zsh/site-functions")

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"

if [ "$(command -v dircolors)" ]; then
	eval "$(dircolors -b)"
	zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

autoload -Uz compinit
mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"
compinit

# Keys
bindkey -e
bindkey '^[f' forward-word
bindkey '^[b' backward-word
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '\e[H' beginning-of-line
bindkey '\e[F' end-of-line
bindkey '^I' menu-complete
bindkey '\e[Z' reverse-menu-complete

# Tool init
SHELL_NAME=zsh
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
