#!/usr/bin/env bash
set -euo pipefail

# Local Ubuntu 22.04 build script for SM-J530FM/DS (j5y17lte) NetHunter kernel
WORKDIR="$(pwd)/build-work"
mkdir -p "$WORKDIR"

if [ ! -d "$WORKDIR/toolchain" ]; then
  git clone --depth=1 -b lineage-19.1 \
    https://github.com/LineageOS/android_prebuilts_gcc_linux-x86_aarch64_aarch64-linux-android-4.9.git \
    "$WORKDIR/toolchain"
fi

if [ ! -d "$WORKDIR/kernel" ]; then
  git clone --depth=1 -b "nethunter" \
    "https://github.com/Thiviyan/KRAKEN_7870_Nethunter.git" \
    "$WORKDIR/kernel"
fi

export ARCH=arm64
export SUBARCH=arm64
export CROSS_COMPILE="$WORKDIR/toolchain/bin/aarch64-linux-android-"

cd "$WORKDIR/kernel"
cp "arch/arm64/configs/exynos7870-j5y17lte_defconfig" .config
if [ -f "arch/arm64/configs/oneui_defconfig" ]; then cat "arch/arm64/configs/oneui_defconfig" >> .config; fi
cat "../../nethunter_j5y17lte.config" >> .config
make olddefconfig
make -j"$(nproc)" Image

if [ ! -d "$WORKDIR/AnyKernel3" ]; then
  git clone --depth=1 https://github.com/osm0sis/AnyKernel3.git "$WORKDIR/AnyKernel3"
fi

rm -rf "$WORKDIR/AnyKernel3/.git"
cp "$WORKDIR/kernel/arch/arm64/boot/Image" "$WORKDIR/AnyKernel3/Image"
cp "../../anykernel/anykernel.sh" "$WORKDIR/AnyKernel3/anykernel.sh"

cd "$WORKDIR/AnyKernel3"
zip -r9 "../../NetHunter-SM-J530FM-j5y17lte-OneUI9-TWRP.zip" . -x "*.git*" "README.md"
echo "Done: NetHunter-SM-J530FM-j5y17lte-OneUI9-TWRP.zip"
