# Plugins
if command -v sheldon >/dev/null 2>&1 && [ -f "${XDG_CONFIG_HOME:-${HOME}/.config}/sheldon/plugins.toml" ]; then
	eval "$(sheldon source)"
fi

# Autoload
if ! command -v compdef >/dev/null 2>&1; then
	autoload -Uz compinit
	compinit -i
fi

# History
HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=10000
SAVEHIST=10000

# Options
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt AUTO_CD
setopt COMPLETE_IN_WORD
setopt AUTO_MENU
setopt INTERACTIVE_COMMENTS
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt CORRECT

# Completion
fpath+=("$HOME/.zfunc")

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"

if [ "$(command -v dircolors)" ]; then
	eval "$(dircolors -b)"
	zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

mkdir -p "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompcache"

# Keys
bindkey -e
bindkey '^[f' forward-word
bindkey '^[b' backward-word
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '\e[H' beginning-of-line
bindkey '\e[F' end-of-line
bindkey '^I' menu-complete
bindkey '\e[Z' reverse-menu-complete

if [ -f /etc/profile.d/defaults.sh ]; then
	source /etc/profile.d/defaults.sh
fi
