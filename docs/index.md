# Manganite

A minimal, cloud-native desktop operating system built on the [Universal Blue](https://universal-blue.org/) [base-main](https://github.com/ublue-os/main) image. It layers the [Umbriel](https://noctalia.dev/umbriel) Wayland compositor (nightly, from Terra) and the [Noctalia](https://noctalia.dev/) shell on top of a desktop-free Fedora base, giving you a tiling desktop with near-zero maintenance — comfortable Super-key shortcuts for launching, workspaces and window movement (press Mod+Shift+F1 anytime for the cheatsheet), plus a precise flat-acceleration mouse, tap-to-click touchpad and wheel-based window switching.

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

## Download

Pick your hardware, then download the matching image:

One GHCR reference per image - no parts to reassemble:

```sh
oras pull ghcr.io/lyranile/manganite-disks:iso-stable             # AMD/Intel ISO (recommended)
oras pull ghcr.io/lyranile/manganite-disks:iso-nvidia-open-stable # NVIDIA ISO
oras pull ghcr.io/lyranile/manganite-disks:qcow2-stable           # VM image
sha256sum -c manganite-x86_64.iso.zst.sha256
cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sig manganite-x86_64.iso.zst
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

Rolling `:iso` follows the latest build; exact versions are pinned as `:iso-<version>`.

### Channels

This table is the canonical list of latest/stable references - every push to `main` cuts a dev release, a `release:` commit cuts stable:

| | Latest (dev, every push) | Stable (`release:` commits) |
| --- | --- | --- |
| Version tag | `vX.Y.0-dev.N` (GitHub prerelease) | `vX.Y.Z` |
| Container | `ghcr.io/lyranile/manganite:latest`, `ghcr.io/lyranile/manganite-nvidia-open:latest` | `ghcr.io/lyranile/manganite:stable`, `ghcr.io/lyranile/manganite-nvidia-open:stable` |
| Disk | `manganite-disks:iso`, `:iso-nvidia-open`, `:qcow2` | `manganite-disks:iso-stable`, `:iso-nvidia-open-stable`, `:qcow2-stable` |
| GitHub | [All releases](https://github.com/lyranile/manganite/releases) | [Latest stable](https://github.com/lyranile/manganite/releases/latest) |

Exact versions are pinned as `:<version>` (containers) or `:<type>-<version>` (disks). Until the first `release:` commit, `:stable`/`-stable` refs and `/releases/latest` do not exist yet - use latest. See [Build](build.md#disk).

## Mission

- **Minimalism** - desktop-free base
- **Reliability** - atomic updates, one-command rollback
- **Tiling-first** - Umbriel + Noctalia, keyboard-driven
- **OCI image** - rebase, pin, reproduce as containers

## Base

Immutable Fedora Atomic (bootc) from Universal Blue `base-main`.

Two variants are published:

- **[manganite](https://github.com/lyranile/manganite/pkgs/container/manganite)** - Stock Fedora kernel modules
- **[manganite-nvidia-open](https://github.com/lyranile/manganite/pkgs/container/manganite-nvidia-open)** - NVIDIA open modules

## Included

- [Base](https://github.com/ublue-os/main) - Universal Blue base
- [Noctalia](https://noctalia.dev/) - Desktop shell
- [Greeter](https://docs.noctalia.dev/greeter/) - Login screen
- [Umbriel](https://docs.noctalia.dev/umbriel/) - Wayland compositor
- [Luciole](https://docs.noctalia.dev/luciole/) - File manager
- [Homebrew](https://brew.sh/) - Package manager for CLI tools
- [Bazaar](https://flathub.org/apps/io.github.kolunmi.Bazaar) - Flatpak apps
- [Secure Boot](https://github.com/ublue-os/akmods/tree/main/certs) - Supported using the Universal Blue signing key
- [Updates](https://github.com/bootc-dev/bootc) - Automatic atomic updates
- [Graphics](https://github.com/ublue-os/akmods) - NVIDIA open akmods with a pinned kernel
