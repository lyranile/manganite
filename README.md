# Manganite

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg">
  <source media="(prefers-color-scheme: light)" srcset="system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg">
  <img alt="Manganite" src="system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg" width="128">
</picture>

[![Release](https://github.com/lyranile/manganite/actions/workflows/release.yml/badge.svg)](https://github.com/lyranile/manganite/actions/workflows/release.yml)
[![Lint](https://github.com/lyranile/manganite/actions/workflows/lint.yml/badge.svg)](https://github.com/lyranile/manganite/actions/workflows/lint.yml)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

A minimal, cloud-native desktop operating system built on the [Universal Blue](https://universal-blue.org/) `base-main` image. It layers the [Umbriel](https://noctalia.dev/umbriel) Wayland compositor (nightly, from Terra) and the [Noctalia](https://noctalia.dev/) shell on top of a desktop-free Fedora base, giving you a tiling, keyboard-driven desktop with near-zero maintenance.

**Packages:**

- AMD/Intel: [`ghcr.io/lyranile/manganite:latest`](https://github.com/lyranile/manganite/pkgs/container/manganite)
- Nvidia: [`ghcr.io/lyranile/manganite-nvidia-open:latest`](https://github.com/lyranile/manganite/pkgs/container/manganite-nvidia-open)

## Mission

Manganite's mission is to provide a small, reliable, and hackable desktop operating system for people who want a tiling Wayland compositor without the weight of a full desktop environment. We aim to deliver:

- **Minimalism**: A desktop-free base with only what you need to work and play.
- **Reliability**: Atomic, image-based updates via `bootc` / `rpm-ostree`, so your system stays consistent and rollback is always one command away.
- **Tiling-first UX**: Umbriel as the compositor and Noctalia as the shell, tuned for keyboard-driven workflows.
- **Cloud-native delivery**: The whole OS is an OCI image. Rebasing, pinning, and reproducing your system is a container operation.

## Getting Started

### Installation

Download (latest stable release): [AMD/Intel - ISO](https://github.com/lyranile/manganite/releases/latest/download/manganite-x86_64.iso.zst.part-00) · [Nvidia - ISO](https://github.com/lyranile/manganite/releases/latest/download/manganite-nvidia-open-x86_64.iso.zst.part-00) · [VM - QCOW2](https://github.com/lyranile/manganite/releases/latest/download/manganite-x86_64.qcow2.zst.part-00)

Disk images exceed GitHub's 2 GiB per-asset limit, so each one ships zstd-compressed and split into parts. Download **all** `.part-*` files of one image into a single folder, verify, then reassemble:

```bash
sha256sum -c manganite-x86_64.iso.zst.sha256
cat manganite-x86_64.iso.zst.part-* | zstd -d -o manganite-x86_64.iso
```

Every push to `main` automatically builds a dev prerelease and moves `:latest`; a commit with a `release:` subject cuts a stable `vX.Y.Z` release, moves `:stable`, and becomes the GitHub "latest" release the links above point to.

Boot the ISO and install as Fedora Atomic - it switches to the signed Manganite image in place. Full steps, Secure Boot enrollment, and requirements: [documentation](./docs/index.md).

### Rebase

Two variants are published:

- **AMD/Intel:** `ghcr.io/lyranile/manganite:latest` (newest build) · `ghcr.io/lyranile/manganite:stable` (last stable release)
- **Nvidia:** `ghcr.io/lyranile/manganite-nvidia-open:latest` · `ghcr.io/lyranile/manganite-nvidia-open:stable`

If you already run a `bootc`-based system (Bazzite, Bluefin, Aurora, Fedora Atomic, or another Universal Blue image), you can switch to Manganite in place:

```bash
# AMD/Intel
sudo bootc switch ghcr.io/lyranile/manganite:latest

# Nvidia
sudo bootc switch ghcr.io/lyranile/manganite-nvidia-open:latest

# Reboot to apply
sudo systemctl reboot
```

To mutate in place without queuing a separate deployment:

```bash
sudo bootc switch --mutate-in-place --transport registry ghcr.io/lyranile/manganite:latest
sudo systemctl reboot
```

After rebooting, confirm the running image:

```bash
sudo bootc status
```

### Roll back

If something goes wrong, roll back to the previous deployment at any time:

```bash
sudo bootc rollback
sudo systemctl reboot
```

### Switch back

You can leave Manganite the same way you arrived - just switch to any other `bootc` image:

```bash
sudo bootc switch ghcr.io/ublue-os/bluefin:stable
sudo systemctl reboot
```

## What's included

- **Base**: Universal Blue `base-main` (Fedora 45, desktop-free).
- **Compositor**: Umbriel (nightly, from Terra) + `xdg-desktop-portal-umbriel`.
- **Shell**: Noctalia (with `noctalia-greeter` on `greetd`).
- **Terminal / tools**: Ghostty, Micro, Zsh (with Zinit), Starship, and Homebrew CLI tools (fastfetch, eza, bat, fzf, zoxide, ripgrep, and more).
- **Package manager**: Homebrew (via `ublue-os/brew`), unpacked on first boot; use `brew` for CLI tools instead of `mise`. A default `Brewfile` is shipped at `/usr/share/ublue-os/Brewfile` (install with `brew bundle --file=/usr/share/ublue-os/Brewfile`).
- **GUI apps** (Flatpak, from Flathub): Firefox, Bazaar, Flatseal, and a curated set of GNOME utilities.
- **Graphics**: NVIDIA open akmods with a pinned kernel (see [NVIDIA](#nvidia)).
- **Updates**: `bootc-fetch-apply-updates.timer` and `flatpak-user-update.timer` enabled by default.

## Secure Boot

Secure Boot is supported using the Universal Blue signing key. After the first installation you will be prompted to enroll the key in your BIOS.

Enter the password `universalblue` when prompted.

If you skip that step, enroll manually:

```bash
sudo mokutil --timeout -1
sudo mokutil --import /etc/pki/akmods/certs/akmods-ublue.der
```

If that key file is not present, download the public key from the akmods repository and import the downloaded file instead: <https://github.com/ublue-os/akmods/raw/main/certs/public_key.der>

## NVIDIA

The default build enables the open NVIDIA stack (`NVIDIA_VARIANT="open"`). It layers prebuilt open NVIDIA akmods and pins the kernel to the version the modules were built against, so do not upgrade the kernel independently. To build a plain (no-NVIDIA) image, set `NVIDIA_VARIANT="none"` before building.

## Building locally

See the [Justfile](./Justfile) and [Repository contents](#repository-contents) for build recipes. Quick start:

```bash
just build
just rechunk
```

Published images are rechunked with [Chunkah](https://github.com/coreos/chunkah), which strips OSTree sysroot data and turns the result into a **plain bootc image** for smaller delta updates.

## Repository contents

- [Containerfile](./Containerfile) - image build entrypoint.
- [tools/chunkah/Dockerfile](./tools/chunkah/Dockerfile) - digest-pinned Chunkah image.
- [build_files/](./build_files/) - build scripts (shared + base).
- [system_files/](./system_files/) - files overlaid onto the image.
- [disk_config/](./disk_config/) - bootc-image-builder configs for ISO/qcow2/raw.
- [Justfile](./Justfile) - local build/run recipes.

## Communications

- **💬 Discussions** - [GitHub Discussions](https://github.com/lyranile/manganite/discussions)
- **📖 Documentation** - [docs](./docs/index.md)
- **🔧 Contributing Guide** - [Contributing](#contributing)

## Community

- [Universal Blue Forums](https://universal-blue.discourse.group/)
- [Universal Blue Discord](https://discord.gg/8RZGC3uFzA)
- [bootc discussion forums](https://github.com/bootc-dev/bootc/discussions)
- Issues: <https://github.com/lyranile/manganite/issues>

## Conduct

This project follows the [Universal Blue Community Guidelines](https://universal-blue.org/contributing.html). We are committed to providing a welcoming and inclusive environment for all contributors and users.

## Contributing

Contributions are welcome. Please open an issue or pull request on GitHub. This project follows the [Universal Blue Community Guidelines](https://universal-blue.org/contributing.html).

## License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.

### Components

Manganite builds upon several open source projects:

- **Fedora Linux** - base operating system foundation
- **Universal Blue** - cloud-native desktop infrastructure (`base-main`)
- **Umbriel** - Wayland compositor
- **Noctalia** - desktop shell
- **Various CNCF / Flatpak projects** - cloud-native tooling and applications

All incorporated components maintain their respective licenses and attributions.

## Star History

<a href="https://star-history.com/#lyranile/manganite&Date">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=lyranile/manganite&type=Date&theme=dark" />
    <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=lyranile/manganite&type=Date" />
    <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=lyranile/manganite&type=Date" />
  </picture>
</a>

---

Made with [Universal Blue](https://universal-blue.org/) and [bootc](https://github.com/bootc-dev/bootc).
