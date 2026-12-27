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

Disk images are built automatically by the [`release.yml`](https://github.com/lyranile/manganite/blob/main/.github/workflows/release.yml) workflow - there is nothing to trigger by hand. Every push to `main` runs one sequenced pipeline: compute version ([git-cliff](https://git-cliff.org/) `--bump`) → build/push container images → build ISO/NVIDIA ISO/QCOW2 from the just-pushed image → create the GitHub Release and upload the disk images.

Channels:

- **Normal push** - dev prerelease `v<next-minor>.0-dev.<run>`. Moves GHCR `:latest` only. Disk parts are attached to the prerelease.
- **`release:` commit** - if any pushed commit has a `release:` (or `release(scope):`) subject, e.g. a squash-merged PR titled `release: v0.2.0 prep`, the push cuts a **stable** `vX.Y.Z` (breaking = major, `feat` = minor, otherwise patch, per git-cliff). It is published as the GitHub latest release and moves GHCR `:stable` (plus `stable-YYYYMMDD`). This is the release `releases/latest/download/...` and `:stable` serve.

Disk images are 5-7 GiB but GitHub release assets are capped at 2 GiB per file, so each image is zstd-compressed, split into `<name>.zst.part-*` assets (1900 MiB each), and shipped with a `<name>.zst.sha256` checksum verified before reassembly - see [Download](index.md#download). Release notes and a full `CHANGELOG.md` are generated with git-cliff in CI and attached to every release; nothing is committed back to the repo.

Pull requests only validate the container build (no push, no disk images), so a broken `disk_config/` change is first exercised by the push that merges it.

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
