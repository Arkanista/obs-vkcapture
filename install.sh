#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${ROOT_DIR}/build"
PREFIX="${PREFIX:-/usr}"
USER_PLUGIN_DIR="${HOME}/.config/obs-studio/plugins/linux-vkcapture"

if [ "${1:-}" = "--uninstall" ]; then
    MANIFEST="${BUILD_DIR}/install_manifest.txt"
    if [ ! -f "${MANIFEST}" ]; then
        echo "Missing ${MANIFEST}; nothing to uninstall." >&2
        exit 1
    fi
    echo "Removing files listed in ${MANIFEST}..."
    xargs -a "${MANIFEST}" -d '\n' sudo rm -f --
    echo "Uninstall complete."
    exit 0
fi

CMAKE_ARGS=(
    -S "${ROOT_DIR}"
    -B "${BUILD_DIR}"
    -DCMAKE_BUILD_TYPE=Release
    -DCMAKE_INSTALL_PREFIX="${PREFIX}"
)

if command -v ninja >/dev/null 2>&1; then
    CMAKE_ARGS+=(-G Ninja)
fi

if [ ! -d /usr/include/vulkan ] && [ -d "${ROOT_DIR}/../Vulkan-Headers/include" ]; then
    CMAKE_ARGS+=(-DVulkan_INCLUDE_DIR="${ROOT_DIR}/../Vulkan-Headers/include")
fi

cmake "${CMAKE_ARGS[@]}"
cmake --build "${BUILD_DIR}"
sudo cmake --install "${BUILD_DIR}"

if [ -d "${USER_PLUGIN_DIR}" ]; then
    echo "Note: Found user-local plugin at ${USER_PLUGIN_DIR}."
    echo "Remove it (rm -rf \"${USER_PLUGIN_DIR}\") so OBS only loads the system plugin."
fi

echo "Installed obs-vkcapture to ${PREFIX}."
