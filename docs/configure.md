# Configure

System defaults live in `/etc/xdg/umbriel/*.toml` and update with the image.
Overrides in `~/.config/umbriel/config.toml` includes overrides per-key.

![Settings](assets/settings.png)

Keyboard layouts chosen at install, switched with `Ctrl+Space`.
To change them later:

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

System configs are managed in `/etc` and update with the image
Personal overrides survive updates in `$HOME`:

- **Environments**: `/etc/profile.d/defaults.sh` (and `defaults.d/`)
- **Zsh Plugins**: `/etc/zshrc.d/plugins.zsh`
- **Terminal Shell**: `/etc/xdg/ghostty/config`
- **Your overrides**: `~/.zshrc`, `~/.bashrc`

## Commands

```sh
just --list        # system recipes
fastfetch          # system summary
ujust bios         # reboot into UEFI menu
ujust clean-system # prune containers, runtimes, deployments
```
