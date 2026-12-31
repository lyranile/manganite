# Build

This page is for contributors and maintainers.

To install or use Manganite, see [Download](download.md) and [Install](install.md).

## Image

See the [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) for build recipes.

Quick start:

```bash
just build
just rechunk
```

Published images are rechunked with Chunkah as a plain bootc image, smaller deltas.

- **Intel/AMD** `just build` (default) - plain base image, no NVIDIA drivers.
- **NVIDIA** `NVIDIA_VARIANT="open" just build` - layers the open NVIDIA akmods.

## Disk

Disk images are built automatically by the [`release.yml`](https://github.com/lyranile/manganite/blob/main/.github/workflows/release.yml) workflow - there is nothing to trigger by hand. Every push to `main` runs the full pipeline.

### Cloudflare R2 and release channels

Stable ISOs are mirrored to Cloudflare R2 at fixed download links ([Download](download.md)).
R2 holds **only the latest stable pair** - AMD/Intel and NVIDIA, ~12.5 GB total,
with free egress. Each stable upload overwrites those files and deletes everything
else in the bucket, so R2 is a "latest stable" mirror, not an archive;
pinned GHCR refs keep older versions.

- **Stable** (`vX.Y.Z`) - cut by a `release:` commit, marked GitHub `latest`,
  and recommended for most users. Updates the R2 links and moves the
  `:stable` / `-stable` GHCR tags.
- **Latest** (`vX.Y.0-dev.N`) - built on every push as a GitHub prerelease.
  Moves the rolling GHCR tags (`:latest`, `:iso`, `:iso-nvidia-open`) but never
  touches R2. For testing unreleased builds.

Until the first stable release, there are no `-stable` refs and the R2 links
serve nothing - use Latest or a pinned (`:iso-vX.Y.Z`) ref.

Maintainer setup: create a public R2 bucket, set repo variable `R2_BUCKET` and
secrets `R2_ACCOUNT_ID`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY` (Object
Read & Write), and point the download links in `docs/download.md`, `README.md`,
and `.github/templates/release-body.md` at the bucket's public domain (e.g.
`dl.manganite.dev`). Leave `R2_BUCKET` empty to skip uploads.

## Repository

- [Containerfile](https://github.com/lyranile/manganite/blob/main/Containerfile) - image build entrypoint.
- [tools/chunkah/Dockerfile](https://github.com/lyranile/manganite/blob/main/tools/chunkah/Dockerfile) - digest-pinned Chunkah image.
- [build_files/](https://github.com/lyranile/manganite/tree/main/build_files) - build scripts (shared + base).
- [system_files/](https://github.com/lyranile/manganite/tree/main/system_files) - files overlaid onto the image.
- [disk_config/](https://github.com/lyranile/manganite/tree/main/disk_config) - bootc-image-builder configs for ISO/raw.
- [Justfile](https://github.com/lyranile/manganite/blob/main/Justfile) - local build/run recipes.
- [docs/](https://github.com/lyranile/manganite/tree/main/docs) - this documentation (mdBook).

## Community

- [GitHub Discussions](https://github.com/lyranile/manganite/discussions) - strongly recommended

- [GitHub Issues](https://github.com/lyranile/manganite/issues)

- [Universal Blue Forums](https://universal-blue.discourse.group/) · [Universal Blue Discord](https://discord.gg/8RZGC3uFzA)

- [bootc discussion forums](https://github.com/bootc-dev/bootc/discussions)

Contributions are welcome - see [Contributing](https://github.com/lyranile/manganite#contributing) in the README.
