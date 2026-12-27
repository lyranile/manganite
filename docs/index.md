# Manganite

<p align="center">
  <img src="https://raw.githubusercontent.com/lyranile/manganite/main/system_files/usr/share/icons/hicolor/scalable/apps/manganite.svg" alt="Manganite logo" width="112">
</p>

**Manganite** is a minimal, cloud-native desktop operating system built on the [Universal Blue](https://universal-blue.org/) `base-main` image.

It layers the [Umbriel](https://noctalia.dev/umbriel) Wayland compositor (nightly, from Terra) and the [Noctalia](https://noctalia.dev/) shell on top of a desktop-free Fedora base, giving you a tiling, keyboard-driven desktop with near-zero maintenance.

It behaves like a traditional desktop — Super-key launcher, workspaces, Alt+Tab switching.

**[Download](#download)** · **[Install](install.md)** · **[Usage](usage.md)** · **[Update](update.md)** · **[Configure](configure.md)** · **[Build](build.md)**

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

## Mission

Manganite's mission is to provide a small, reliable, and hackable desktop operating system for people who want a tiling Wayland compositor without the weight of a full desktop environment.

We aim to deliver:

- **Minimalism**

  A desktop-free base with only what you need to work and play.

- **Reliability**

  Atomic, image-based updates via `bootc` / `rpm-ostree`, so your system stays consistent and rollback is always one command away.

- **Tiling-first UX**

  Umbriel as the compositor and Noctalia as the shell, tuned for keyboard-driven workflows.

- **Cloud-native delivery**

  The whole OS is an OCI image. Rebasing, pinning, and reproducing your system is a container operation.

## Download

Pick your hardware, then download the matching image:

- <img src="assets/amd.svg" alt="AMD logo" width="24" style="vertical-align:middle"> <img src="assets/intel.svg" alt="Intel logo" width="24" style="vertical-align:middle"> **[AMD / Intel — ISO](https://github.com/lyranile/manganite/releases/latest/download/manganite-stable-x86_64.iso)**

  Bare-metal install (recommended)

- <img src="assets/nvidia.svg" alt="NVIDIA logo" width="24" style="vertical-align:middle"> **[NVIDIA — ISO](https://github.com/lyranile/manganite/releases/latest/download/manganite-nvidia-open-stable-x86_64.iso)**

  Systems with an NVIDIA GPU

- **[VM — QCOW2](https://github.com/lyranile/manganite/releases/latest/download/manganite-stable-x86_64.qcow2)**

  Virtual machines

Verify your download — checksums ship with every release:

```sh
sha256sum -c SHA256SUMS
```

Disk images are uploaded to each stable release as it is published.

Until the first stable release is cut, trigger the `build-disk.yml` workflow instead — see [Build](build.md#disk-images).

## Base

Immutable Fedora Atomic (bootc) from Universal Blue `base-main` (Fedora 45, desktop-free).

Two variants are published:

- **[`manganite`](https://github.com/lyranile/manganite/pkgs/container/manganite)**

  Stock Fedora kernel modules

- <img src="assets/nvidia.svg" alt="NVIDIA logo" width="24" style="vertical-align:middle"> **[`manganite-nvidia-open`](https://github.com/lyranile/manganite/pkgs/container/manganite-nvidia-open)**

  NVIDIA open modules

## What's Included

- **Compositor** — Umbriel (nightly, from Terra) + `xdg-desktop-portal-umbriel`

  [Usage →](usage.md)

- **Shell** — Noctalia, with `noctalia-greeter` on `greetd`

  [Usage →](usage.md)

- **Terminal / Tools** — Ghostty, Micro, Zsh (with Zinit), Starship, and Homebrew CLI tools

  [Configure →](configure.md)

- **GUI Apps** — Firefox, Bazaar, Flatseal, and a curated set of GNOME utilities (Flatpak, from Flathub)

  [Usage →](usage.md#apps)

- **Graphics** — NVIDIA open akmods with a pinned kernel

  [Install →](install.md#nvidia)

- **Secure Boot** — supported using the Universal Blue signing key

  [Install →](install.md#secure-boot)

- **Updates** — atomic `bootc` updates with automatic timers enabled by default

  [Update →](update.md)

---

**Next:** [Install →](install.md)
