# Manganite global zsh setup (canonical, system-wide).
#
# Activation: primarily the ~/.zshrc shim (stock /etc/zsh/zshenv sets
# NO_GLOBAL_RCS, which skips the global /etc/zsh/zshrc on this base);
# the snippet appended to /etc/zsh/zshrc at build time
# (build_files/base/08-shell.sh) covers bases without it. The load
# guard below prevents double-loading when both paths run. Lives
# here, not in ~/.zshrc, so image upgrades update it for all users
# without touching $HOME (past the one-time shim sync).

# Load guard (see /etc/profile.d/99-manganite.sh).
if [ -n "${_MANGANITE_ZSHRC_LOADED:-}" ]; then
	return 0 2>/dev/null || exit 0
fi
_MANGANITE_ZSHRC_LOADED=1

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

# Shared env/aliases/tool init last (after compinit above, where the
# old ~/.zshrc sourced ~/.profile). For login shells the env part
# already ran via /etc/zprofile -> /etc/profile and is idempotent;
# the additions run here for the first time (see deferral there).
if [ -f /etc/profile.d/99-manganite.sh ]; then
	source /etc/profile.d/99-manganite.sh
fi
