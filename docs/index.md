# Manganite

An immutable Fedora Atomic desktop: the **Umbriel** Wayland compositor with the **Noctalia** shell, built as a bootc image on Universal Blue. It behaves like a traditional desktop — Super-key launcher, workspaces, Alt+Tab switching — see [Usage](usage.md).

<img src="assets/background.svg" alt="Manganite desktop background" style="width:100%;border-radius:12px">

## Download

| Download | Use it for |
|---|---|
| [AMD/Intel — ISO](https://github.com/lyranile/manganite/releases/latest/download/manganite-stable-x86_64.iso) | Bare-metal install (recommended) |
| [Nvidia — ISO](https://github.com/lyranile/manganite/releases/latest/download/manganite-nvidia-open-stable-x86_64.iso) | Systems with an NVIDIA GPU |
| [VM — QCOW2](https://github.com/lyranile/manganite/releases/latest/download/manganite-stable-x86_64.qcow2) | Virtual machines |

Verify your download (checksums ship with every release):

```sh
sha256sum -c SHA256SUMS
```

## Base

Immutable Fedora Atomic (bootc) from Universal Blue `base-main`:

| Image | Kernel modules |
|---|---|
| `manganite` | Stock Fedora kernel modules |
| `manganite-nvidia-open` | NVIDIA open modules |

[Install →](install.md) · [Usage →](usage.md)
