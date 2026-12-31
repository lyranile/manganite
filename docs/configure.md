# Configure

System defaults live in `/etc/xdg/umbriel/*.toml` and update with the image.

Your copy in `~/.config/umbriel/config.toml` (seeded) includes them, overrides per-key - edit there.

![Settings](assets/settings.png)

Keyboard layouts chosen at install are used as-is - switch with `Ctrl+Space`. To change them later (replace `us,de` with your layouts):

```sh
sudo localectl set-x11-keymap us,de pc105 '' grp:alt_shift_toggle
umbriel msg config-reload
umbriel keyboard-layouts # check: * = active
```

## Homebrew

Use Homebrew `brew` for CLI tools instead of `mise` and other installers like `dnf`.

```sh
brew bundle --file=/usr/share/ublue-os/Brewfile
```

## Terminal

System config in `/etc` and update with the image, while personal overrides survive updates in `$HOME`:

- **Environment, aliases, and tool init**

  `/etc/profile.d/defaults.sh` (+ `defaults.d/`)

- **Zsh history, plugins, and keys**

  `/etc/zshrc.d/plugins.zsh`

- **Terminal shell**

  `/etc/xdg/ghostty/config` (`command = /usr/bin/zsh`)

- **Your overrides**

  `~/.zshrc`, `~/.bashrc`

## Commands

```sh
just --list        # system recipes
fastfetch          # system summary
ujust bios         # reboot into UEFI menu
ujust clean-system # prune containers, runtimes, deployments
```
