# Configure

System defaults live in `/etc/xdg/umbriel/*.toml` and update with the image.

Your copy in `~/.config/umbriel/config.toml` (seeded on install) includes them and overrides per-key — edit there, not in `/etc`.

![Settings](assets/settings.png)

## Homebrew

Homebrew (via `ublue-os/brew`) is unpacked on first boot; use `brew` for CLI tools instead of `mise`.

A default `Brewfile` is shipped at `/usr/share/ublue-os/Brewfile` — install or update it with:

```sh
brew bundle --file=/usr/share/ublue-os/Brewfile
```

Bundled tools include:

- fastfetch, eza, bat, fzf, ripgrep, zoxide, fd, bottom

- duf, cava, rclone, podman-compose, trash-cli

- starship, zinit

## Terminal

The terminal stack is Ghostty running Zsh (with Zinit), prompted by Starship, with Micro as the default editor.

System shell configuration ships in `/etc` so image updates replace it wholesale — personal overrides belong in your home files and survive updates.

Where things live:

- **Environment, aliases, and tool init**

  `/etc/profile.d/defaults.sh` (+ `defaults.d/`)

- **Zsh history, plugins, and keys**

  `/etc/zshrc.d/plugins.zsh`

- **Terminal shell**

  `/etc/xdg/ghostty/config` (`command = /usr/bin/zsh`)

- **Your overrides**

  `~/.zshrc`, `~/.bashrc` (appended below the system sourcing)

## Commands

```sh
just --list        # system recipes
fastfetch          # system summary
ujust bios         # reboot into UEFI menu
ujust clean-system # prune containers, runtimes, deployments
```

---

**Next:** [Build →](build.md)
