## [unreleased]

### 🚀 Features

- Initial image dependencies
- Dms initial image
- Releasing initial bazzite based dms image
- Updating ci and docs as well as restructuring folders
- Changing base image to 44 and adapting image template
- Adding ci relevant to fit the build
- Update base image and runners
- Simplifying cicd
- Adding precommit to auto commit bumps
- Adding precommit to auto commit bumps
- Adding cosign signature keys
- Changing default packages
- Changing base and installing nvidia
- Adding icon and basing on dms
- Fixing main image and the base
- Fixing loading modules on image boot
- Installing os prober and the utilities for nvidia
- Remaking containerfile
- Redoing nvidia installation
- Fixing loading modules on image boot
- Redoing file structure
- Adding nvidia drivers
- Adding nvidia drivers
- Redoing nvidia installation
- Adding nvidia drivers
- Readding image name
- Redoing nvidia installation
- Integrating noctalia and configurations
- Fixing files sizes and os integrations
- Fixing files sizes and os integrations
- Adding theme
- Adding theme
- Moving configs
- Adding configurations
- Adding configurations
- Moving to greetd
- Update iso
- Switching greeter
- Switching greeter
- Fixing greeter issue
- Fixing greeter issue
- Updating volume
- Updating ci and adding modules
- Updating ci and adding modules
- Adding build files
- Separating build files and scripts
- Adding build of image with greeter
- Adding build of image with greeter
- Adding systemd users
- Separating users to files and adding permissions
- Adding default packages for installation
- Adding build of image with greeter
- Adding build of image with greeter
- Adding build of image with greeter
- Adding build of image with greeter
- Adding build of image with greeter
- Adding actions
- Fixing flatpak
- Fixing flatpak
- Readding preinstallation
- Readding preinstallation
- Use tokyo-night starship preset, fix eza aliases (SC2139), swap btop/nvtop for bottom
- Remove static starship.toml (generate at build), remove gsettings block, keep bash (required by dnf5)
- Adding actions
- Add nautilus, sushi, papers-nautilus, file-roller-nautilus, nautilus-extensions
- Add bazaar background service (like Bluefin), enable GNOME window buttons (minimize/maximize/close), force Umbriel title bars
- Adding bazaar service
- Add bazaar alias to profile
- Linting toml files
- Remove s3 (#48)
- Simpler installation methods and organization (#60)
- Simpler installation methods and organization (#71)
- Image same name fix (#73)

### 🐛 Bug Fixes

- Updating justfile to template
- Inline eza flags (SC2139), regenerate starship tokyo-night preset at correct path
- Remove cache

### ⚙️ Miscellaneous Tasks

- Replace taplo with tombi TOML formatter in pre-commit
- Simplify bazaar config to minimal setup (remove blocklists and hooks)
- Remove bazaar.yaml (not required for background service)
