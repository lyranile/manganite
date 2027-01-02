#!/usr/bin/bash

echo "::group:: ===$(basename "$0")==="

set -eoux pipefail

INSTALLATION=builtin

retry_installation() {
	for _ in 1 2 3; do
		"$@" && return 0
		sleep 10
	done
	return 1
}

retry_installation flatpak remote-add --installation="${INSTALLATION}" --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# shellcheck source=/dev/null
source "$(dirname "$0")/../shared/flatpaks.sh"

retry_installation flatpak install --installation="${INSTALLATION}" -y --noninteractive flathub "${FLATPAK_APPS[@]}"

flatpak uninstall --installation="${INSTALLATION}" --unused -y --noninteractive

FILE_CONTEXTS=/etc/selinux/targeted/contexts/files/file_contexts
if [[ -f "${FILE_CONTEXTS}" ]]; then
	printf '/usr/share/flatpak/installations/builtin(/.*)?\t\t\tsystem_u:object_r:usr_t:s0\n' >>"${FILE_CONTEXTS}"
	sefcontext_compile "${FILE_CONTEXTS}" || true
fi

echo "::endgroup::"
