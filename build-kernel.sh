#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

git submodule update --init --recursive

PATCH="patches/kernelsu/0001-fix-hisi-ebitmap-decl.patch"
if git -C KernelSU apply --check "$PATCH" >/dev/null 2>&1; then
	git -C KernelSU apply "$PATCH"
fi

CROSS_COMPILE="${CROSS_COMPILE:-aarch64-linux-gnu-}"

make ARCH=arm64 CROSS_COMPILE="$CROSS_COMPILE" merge_denver_defconfig
make ARCH=arm64 CROSS_COMPILE="$CROSS_COMPILE" -j"$(nproc)"
