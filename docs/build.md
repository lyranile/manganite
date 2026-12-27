# Build

This page is for contributors and maintainers.

To install or use Manganite, see [Download](index.md) and [Install](install.md).

## Building Locally

See the [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) for build recipes.

Quick start:

```bash
just build
just rechunk
```

Published images are rechunked (Chunkah) - plain bootc image, smaller deltas.

The default build enables the open NVIDIA stack (`NVIDIA_VARIANT="open"`).

To build a plain (no-NVIDIA) image locally, set `NVIDIA_VARIANT="none"` before building:

```bash
NVIDIA_VARIANT="none" just build
```

## Disk Images

Disk images are built by the [`build-disk.yml`](https://github.com/lyranile/manganite/blob/main/.github/workflows/build-disk.yml) workflow:

- **On release** - builds ISO/NVIDIA ISO/QCOW2 (amd64), uploads with `SHA256SUMS` to the release.

- **Manually** - trigger `build-disk.yml`, pick platform; download from job artifacts (7 days), or pass `release_tag` to upload to an existing release.

## Repository Contents

- [Containerfile](https://github.com/lyranile/manganite/blob/main/Containerfile) - image build entrypoint.

- [tools/chunkah/Dockerfile](https://github.com/lyranile/manganite/blob/main/tools/chunkah/Dockerfile) - digest-pinned Chunkah image.

- [build_files/](https://github.com/lyranile/manganite/tree/main/build_files) - build scripts (shared + base).

- [system_files/](https://github.com/lyranile/manganite/tree/main/system_files) - files overlaid onto the image.

- [disk_config/](https://github.com/lyranile/manganite/tree/main/disk_config) - bootc-image-builder configs for ISO/qcow2/raw.

- [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) - local build/run recipes.

- [docs/](https://github.com/lyranile/manganite/tree/main/docs) - this documentation (mdBook).

## Community

- [GitHub Discussions](https://github.com/lyranile/manganite/discussions) - strongly recommended

- [GitHub Issues](https://github.com/lyranile/manganite/issues)

- [Universal Blue Forums](https://universal-blue.discourse.group/) · [Universal Blue Discord](https://discord.gg/8RZGC3uFzA)

- [bootc discussion forums](https://github.com/bootc-dev/bootc/discussions)

Contributions are welcome - see [Contributing](https://github.com/lyranile/manganite#contributing) in the README.
