# Configure

System defaults live in `/etc/xdg/umbriel/*.toml` and update with the image.
Your copy in `~/.config/umbriel/config.toml` includes them and can be modified.

![Settings](assets/settings.png)

Keyboard layouts can be switched with `Ctrl+Space`.

```sh
umbriel msg config-reload
umbriel keyboard-layouts
```

## Homebrew

Use Homebrew `brew` for CLI tools instead of `mise` and other installers like `dnf`.

```sh
brew bundle --file=/usr/share/ublue-os/Brewfile
```

## Terminal

System config in `/etc` and update with the image, while personal overrides survive updates in `$HOME`:

- **Environment, aliases, and tool init**: `/etc/profile.d/defaults.sh` (and `defaults.d/`)
- **Zsh history, plugins, and keys**: `/etc/zshrc.d/plugins.zsh`
- **Terminal shell**: `/etc/xdg/ghostty/config` (`command = /usr/bin/zsh`)
- **Your overrides**: `~/.zshrc`, `~/.bashrc`

## Commands

```sh
just --list        # system recipes
fastfetch          # system summary
ujust bios         # reboot into UEFI menu
ujust clean-system # prune containers, runtimes, deployments
```
