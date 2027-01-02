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

## CLI tools

System packages are installed with the image via `dnf`.
User packages as forumals are installed with `brew`:

```sh
brew install <formula>
```

## Terminal

System configs live in `/etc` and update with the image.
Personal overrides survive updates in `$HOME`:

- **Environments**: `/etc/profile.d/defaults.sh` (and `defaults.d/`)
- **Zsh Plugins**: `/etc/zshrc.d/plugins.zsh`
- **Zsh Manager**: `/etc/skel/.config/sheldon/plugins.toml` (and `~/.config/sheldon/plugins.toml`)
- **Prompt**: `/etc/skel/.config/starship.toml` (and `~/.config/starship.toml`)
- **Terminal Shell**: `/etc/xdg/ghostty/config` (and `~/.config/ghostty/config`)
- **Shell Rc**: `~/.zshrc`, `~/.bashrc`

## Commands

```sh
just --list        # system recipes
fastfetch          # system summary
ujust bios         # reboot into UEFI menu
ujust clean-system # prune containers, runtimes, deployments
```
