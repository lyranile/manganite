## Configure

System defaults live in `/etc/xdg/umbriel/*.toml` and update with the image. Your copy in `~/.config/umbriel/config.toml` (seeded on install) includes them and overrides per-key — edit there, not in `/etc`.

![Settings](assets/settings.png)

## Commands

```sh
just --list        # system recipes
fastfetch          # system summary
ujust bios         # reboot into UEFI menu
ujust clean-system # prune containers, runtimes, deployments
```

System shell configuration ships in `/etc` so image updates replace it wholesale — personal overrides belong in your home files and survive updates.

| What | Where |
|---|---|
| Env + aliases + tool init | `/etc/profile.d/defaults.sh` (+ `defaults.d/`) |
| Zsh history/plugins/keys | `/etc/zshrc.d/plugins.zsh` |
| Terminal shell | `/etc/xdg/ghostty/config` (`command = /usr/bin/zsh`) |
| Your overrides | `~/.zshrc`, `~/.bashrc` (appended below the system sourcing) |
