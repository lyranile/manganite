# Usage

Noctalia is the shell — bar, dock, launcher, control center, notifications and session menus. Umbriel is the compositor underneath: it owns workspaces, tiling/scrolling layouts and the keybinds below. Keys follow the traditional desktop model (GNOME/Windows-shaped): tap `Super` for the launcher, `Alt+Tab` to switch windows, `Super+1…9` for workspaces.

![Desktop](assets/screenshots/desktop.png)

## Keys

`Super` = `Mod`.

| Keys | Action |
|---|---|
| `Super` | Launcher |
| `Super+Return`, `Super+T` | Terminal |
| `Super+E`, `Super+P` | Files |
| `Super+1…9` | Workspace |
| `Super+Shift+1…9` | Window → workspace |
| `Super+←↓↑→`, `Super+HJKL` | Focus window |
| `Super+Shift+arrows` | Move window |
| `Super+Ctrl+arrows` | Window → other monitor |
| `Alt+Tab` | Window switcher |
| `Super+D`, `Super+O` | Overview |
| `Super+F` / `Super+M` | Fullscreen / maximize |
| `Super+Q` | Close window |
| `Super+L` | Lock |
| `Super+I` / `Super+A` | Settings / Control Center |
| `Super+V` / `Super+N` | Clipboard / Notifications |
| `Super+X` | Session menu |
| `Super+Shift+F1` | Keybind cheatsheet |
| `Print` / `Shift+Print` | Screenshot region / full screen |

![Launcher](assets/screenshots/launcher.png)

## Panels

- `Super+A` — Control Center: Wi-Fi, Bluetooth, brightness, audio
- `Super+N` — Notifications
- `Super+V` — Clipboard history
- `Super+X` — Session: lock, logout, reboot, shutdown

## Mouse

Click bar/dock icons to open panels. Drag windows by their title area; `Super+drag` moves floaters.

## Apps

- **Bazaar** — Flathub app store (preinstalled Flatpaks included)
- **Warehouse** — Flatpak manager: pin versions, roll back, prune unused runtimes
- **Homebrew** — CLI tools from `/usr/share/ublue-os/Brewfile`, installed on first boot

## Configuration

System defaults live in `/etc/xdg/umbriel/*.toml` and update with the image. Your copy in `~/.config/umbriel/config.toml` (seeded on install) includes them and overrides per-key — edit there, not in `/etc`.

## First run

```sh
# defaults already applied; change in ~/.zshrc and ~/.bashrc
just --list        # system recipes: update, toggle-updates, …
fastfetch          # system summary
ujust bios         # reboot into UEFI menu (e.g. Windows boot entry)
ujust clean-system # prune containers, unused Flatpak runtimes, old deployments
```
