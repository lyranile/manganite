${RELEASE_NOTES}
${PACKAGE_CHANGES}

### Download

- [⬇ AMD/Intel ISO](https://dl.manganite.dev/${VERSION_TAG}/manganite-x86_64.iso.zst)
- [⬇ NVIDIA ISO](https://dl.manganite.dev/${VERSION_TAG}/manganite-nvidia-open-x86_64.iso.zst)

Latest stable: https://dl.manganite.dev/manganite-x86_64.iso.zst (substitute the filename above).
Verify/unpack steps: https://lyranile.github.io/manganite/download#verify-and-unpack
Container images (for rebasing): ${REGISTRY}/manganite:latest · ${REGISTRY}/manganite:stable (also -nvidia-open).

Or pull the same images pinned to this release with ORAS:

oras pull ${DISK_REGISTRY}:iso-${VERSION_TAG}             # AMD/Intel ISO
oras pull ${DISK_REGISTRY}:iso-nvidia-open-${VERSION_TAG} # NVIDIA ISO

### How to rebase

For current users, type the following to rebase to this version:
```bash
# AMD/Intel
sudo bootc switch --enforce-container-sigpolicy ${REGISTRY}/manganite:${STREAM_TAG}
# NVIDIA
sudo bootc switch --enforce-container-sigpolicy ${REGISTRY}/manganite-nvidia-open:${STREAM_TAG}
# Pin this exact version by replacing the tag with ${VERSION_TAG}
```

### Documentation

Be sure to read the [documentation](https://lyranile.github.io/manganite/) for more information on how to use your cloud native system.
