# Usage

Noctalia is the shell — bar, dock, launcher, control center, notifications and session menus — with `noctalia-greeter` on `greetd` at login.

Umbriel is the compositor underneath (nightly, from Terra, with `xdg-desktop-portal-umbriel`): it owns workspaces, tiling/scrolling layouts and the keybinds below.

Keys follow the traditional desktop model (GNOME/Windows-shaped): tap `Super` for the launcher, `Alt+Tab` to switch windows, `Super+1…9` for workspaces.

![Shortcuts](assets/shortcuts.png)

## Keys

`Super` = `Mod`.

### Launching

- `Super` — Launcher

- `Super+Return`, `Super+T` — Terminal

- `Super+E`, `Super+P` — Files

### Workspaces

- `Super+1…9` — Go to workspace

- `Super+Shift+1…9` — Window → workspace

- `Super+←↓↑→`, `Super+HJKL` — Focus window

- `Super+Ctrl+arrows` — Window → other monitor

### Windows

- `Alt+Tab` — Window switcher

- `Super+D`, `Super+O` — Overview

- `Super+F` / `Super+M` — Fullscreen / maximize

- `Super+Shift+arrows` — Move window

- `Super+Q` — Close window

### System

- `Super+L` — Lock

- `Super+I` / `Super+A` — Settings / Control Center

- `Super+V` / `Super+N` — Clipboard / Notifications

- `Super+X` — Session menu

- `Super+Shift+F1` — Keybind cheatsheet

- `Print` / `Shift+Print` — Screenshot region / full screen

![Launcher](assets/launcher.png)

## Panels

- `Super+A` — Control Center: Wi-Fi, Bluetooth, brightness, audio

- `Super+N` — Notifications

- `Super+V` — Clipboard history

- `Super+X` — Session: lock, logout, reboot, shutdown

## Mouse

Click bar/dock icons to open panels.

Drag windows by their title area; `Super+drag` moves floaters.

## Apps

GUI apps ship as Flatpaks from Flathub:

- **Firefox** — browser

- **Bazaar** — Flathub app store (preinstalled Flatpaks included)

- **Flatseal** — Flatpak permissions manager

- **GNOME utilities** — Baobab, Calculator, Characters, Clocks, Decibels, Logs, Loupe, Papers, Showtime, Snapshot, and Text Editor

CLI tools ship via **Homebrew** — see [Configure](configure.md#homebrew).

---

**Next:** [Update →](update.md)
