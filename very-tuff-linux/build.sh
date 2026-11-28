#!/usr/bin/env bash
# Very Tuff Linux (IRON) - one-command ISO build.
# Works on: any Linux with Docker (recommended), or a Debian/Ubuntu host as root.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p out

if [ "$(id -u)" -eq 0 ] && command -v apt-get >/dev/null 2>&1 && [ -z "${FORCE_DOCKER:-}" ]; then
    echo "[IRON] Debian-like host, building directly..."
    bash scripts/inner-build.sh
elif command -v docker >/dev/null 2>&1; then
    echo "[IRON] Building inside debian:trixie container..."
    docker run --rm --privileged \
        -e HOST_UID="$(id -u)" -e HOST_GID="$(id -g)" \
        -v "$PWD":/work -w /work \
        debian:trixie bash /work/scripts/inner-build.sh
else
    echo "Need Docker, or run as root on Debian/Ubuntu:  sudo ./build.sh" >&2
    exit 1
fi

bash scripts/validate-iso.sh out/very-tuff-linux-amd64.iso
