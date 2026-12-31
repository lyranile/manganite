# Download

Official downloads - pick your GPU, that's the only choice.
This is the only place download links appear; other pages link here.

## ISO

For installing on bare metal. See [Install](install.md) for writing it to USB and booting.

- **[AMD/Intel ISO](https://dl.manganite.dev/manganite-x86_64.iso.zst)**
- **[NVIDIA ISO](https://dl.manganite.dev/manganite-nvidia-open-x86_64.iso.zst)** (RTX 20-series / GTX 16-series or newer)

One file per link. See [Verify and unpack](#verify-and-unpack) to check and decompress it.

## VM image

Same system as a `qcow2`, for trying it in a VM:

- **[VM image](https://dl.manganite.dev/manganite-x86_64.qcow2.zst)**

## Versions

Links above serve the latest stable release. Every build also lives under
its version - e.g. `https://dl.manganite.dev/v0.1.0/manganite-x86_64.iso.zst` -
and [Releases](https://github.com/lyranile/manganite/releases) lists them all.

## Verify and unpack

Each download has a `.sha256` and `.sha256.sig` sidecar next to it. Grab
[`cosign.pub`](https://github.com/lyranile/manganite/blob/main/cosign.pub) from the repo root, then -
example for the AMD/Intel ISO:

```sh
sha256sum -c manganite-x86_64.iso.zst.sha256
cosign verify-blob --key cosign.pub --signature manganite-x86_64.iso.zst.sha256.sig manganite-x86_64.iso.zst.sha256
zstd -d -o manganite-x86_64.iso manganite-x86_64.iso.zst
```

For NVIDIA, substitute `manganite-nvidia-open-x86_64.iso.zst`; for the VM, `.qcow2.zst`.

## Or pull with ORAS

Prefer one command? The same files pull as a single ORAS artifact:

```sh
oras pull ghcr.io/lyranile/manganite-disks:iso             # AMD/Intel ISO
oras pull ghcr.io/lyranile/manganite-disks:iso-nvidia-open # NVIDIA ISO
oras pull ghcr.io/lyranile/manganite-disks:qcow2           # VM image
```

## Already running a bootc system?

Skip the ISO and [rebase in place](install.md#rebase) instead - your home directory is preserved.
