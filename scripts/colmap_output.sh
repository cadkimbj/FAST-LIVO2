#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FAST_LIVO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

TARGET_DIRS=(
    "${FAST_LIVO_DIR}/Log/Colmap/images"
    "${FAST_LIVO_DIR}/Log/Colmap/sparse/0"
)

for dir in "${TARGET_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        rm -rf "$dir"
        echo "Removed: $dir"
    else
        echo "Not found: $dir"
    fi
done

for dir in "${TARGET_DIRS[@]}"; do
    mkdir -p "$dir"
    echo "Created: $dir"
done

