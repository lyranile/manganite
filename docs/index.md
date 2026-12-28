# Manganite

A minimal, cloud-native desktop operating system built on the [Universal Blue](https://universal-blue.org/) `base-main` image. It layers the [Umbriel](https://noctalia.dev/umbriel) Wayland compositor (nightly, from Terra) and the [Noctalia](https://noctalia.dev/) shell on top of a desktop-free Fedora base, giving you a tiling, keyboard-driven desktop with near-zero maintenance.

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

## Download

Pick your hardware, then download the matching image:

One GHCR reference per image - no parts to reassemble:

```sh
oras pull ghcr.io/lyranile/manganite-disks:iso-stable             # AMD/Intel ISO (recommended)
oras pull ghcr.io/lyranile/manganite-disks:iso-nvidia-open-stable # NVIDIA ISO
oras pull ghcr.io/lyranile/manganite-disks:qcow2-stable           # VM image
sha256sum -c manganite-x86_64.iso.zst.sha256
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

Rolling `:iso` follows the latest build; exact versions are pinned as `:iso-<version>`.

Every push to `main` automatically publishes a dev prerelease (`:latest`); a commit with a `release:` subject cuts a stable release - that moves `:stable` and the `:*-stable` disk refs above, which carry the checksums with them. See [Build](build.md#disk-images) for how releases are cut.

## Projects

- [Noctalia - Shell](https://noctalia.dev/) - desktop shell
- [Umbriel - Compositor](https://docs.noctalia.dev/umbriel/) - Wayland compositor
- [Luciole - Files](https://docs.noctalia.dev/luciole/) - file manager
- [Greeter - Greeter](https://docs.noctalia.dev/greeter/) - login screen

## Mission

- **Minimalism** - desktop-free base
- **Reliability** - atomic updates, one-command rollback
- **Tiling-first** - Umbriel + Noctalia, keyboard-driven
- **OCI image** - rebase, pin, reproduce as containers

## Base

Immutable Fedora Atomic (bootc) from Universal Blue `base-main` (Fedora, desktop-free).

Two variants are published:

- **[manganite](https://github.com/lyranile/manganite/pkgs/container/manganite)** - Stock Fedora kernel modules
- **[manganite-nvidia-open](https://github.com/lyranile/manganite/pkgs/container/manganite-nvidia-open)** - NVIDIA open modules

## What's Included

- **Compositor** - Umbriel (nightly, from Terra) + `xdg-desktop-portal-umbriel`
- **Shell** - Noctalia, with `noctalia-greeter` on `greetd`
- **Terminal / Tools** - Ghostty, Micro, Zsh (with Zinit), Starship, and Homebrew CLI tools
- **GUI Apps** - Firefox, Bazaar, Flatseal, and a curated set of GNOME utilities (Flatpak, from Flathub)
- **Graphics** - NVIDIA open akmods with a pinned kernel
- **Secure Boot** - supported using the Universal Blue signing key
- **Updates** - atomic `bootc` updates with automatic timers enabled by default
