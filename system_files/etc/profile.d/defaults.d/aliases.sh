# shellcheck shell=bash

# Editor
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
	flatpak_alias warehouse io.github.flattool.Warehouse
	flatpak_alias pika org.gnome.PikaBackup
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
