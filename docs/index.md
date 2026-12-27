# Manganite

A minimal, cloud-native desktop operating system built on the [Universal Blue](https://universal-blue.org/) `base-main` image. It layers the [Umbriel](https://noctalia.dev/umbriel) Wayland compositor (nightly, from Terra) and the [Noctalia](https://noctalia.dev/) shell on top of a desktop-free Fedora base, giving you a tiling, keyboard-driven desktop with near-zero maintenance.

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

## Download

Pick your hardware, then download the matching image:

- [AMD / Intel - ISO (part 1)](https://github.com/lyranile/manganite/releases/latest/download/manganite-x86_64.iso.zst.part-00) - Bare-metal install (recommended)
- [NVIDIA - ISO (part 1)](https://github.com/lyranile/manganite/releases/latest/download/manganite-nvidia-open-x86_64.iso.zst.part-00) - Systems with an NVIDIA GPU
- [VM - QCOW2 (part 1)](https://github.com/lyranile/manganite/releases/latest/download/manganite-x86_64.qcow2.zst.part-00) - Virtual machines

Disk images exceed GitHub's 2 GiB per-asset limit, so each ships zstd-compressed and split into parts (`.part-00`, `.part-01`, ... on the [latest release](https://github.com/lyranile/manganite/releases/latest)). Download **all** parts of one image into a single folder, verify, then reassemble:

```sh
sha256sum -c manganite-x86_64.iso.zst.sha256
cat manganite-x86_64.iso.zst.part-* | zstd -d -o manganite-x86_64.iso
```

Every push to `main` automatically publishes a dev prerelease (`:latest`); a commit with a `release:` subject cuts a stable release - that is what the links above serve (`releases/latest`), what `:stable` points at, and where the checksums live. See [Build](build.md#disk-images) for how releases are cut.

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
