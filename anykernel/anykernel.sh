# AnyKernel3 Ramdisk Mod Script
# Target: Samsung Galaxy J5 (2017) SM-J530FM/DS (j5y17lte)
# Maintained for One UI 1.1 (Android 9) with Magisk preservation

## AnyKernel setup
properties() { '
kernel.string=Kali NetHunter Kernel - SM-J530FM (j5y17lte) by j5y17lte-builder
do.devicecheck=1
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=j5y17lte
device.name2=j5y17ltexx
device.name3=SM-J530FM
device.name4=SM-J530F
device.name5=SM-J530FM/DS
supported.versions=9
supported.patchlevels=
'; }

## AnyKernel install
# Exynos 7870 non-A/B boot partition
block=auto;
is_slot_device=0;
ramdisk_compression=auto;

. tools/ak3-core.sh;

# Dump boot.img while keeping existing Magisk ramdisk & stock DTB intact
dump_boot;

# Repack boot.img with new compiled kernel Image only
# (Preserves existing Exynos DTB and Magisk root patch in ramdisk)
write_boot;
