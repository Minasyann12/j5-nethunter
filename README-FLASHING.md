# Kali NetHunter Kernel — SM-J530FM/DS (j5y17lte)

Target profile:
- Device: Samsung Galaxy J5 (2017) SM-J530FM/DS (j5y17lte)
- OS: Android 9 (Pie) / One UI 1.1 (preserve)
- Firmware baseline: J530FMXXSBCUD1 (Kernel 3.18.91-16642474)
- Kernel source: https://github.com/Thiviyan/KRAKEN_7870_Nethunter.git (branch: nethunter)

## 1. Build the TWRP-Flashable ZIP on GitHub (Free, No Local Linux Required)
1. Create a new repository on GitHub (public or private).
2. Upload all files from this build kit into the root of your repository (keep the `.github/workflows/` folder structure intact).
3. Open the **Actions** tab in your GitHub repository.
4. Click **Build NetHunter Kernel (SM-J530FM / j5y17lte)** -> **Run workflow**.
5. Wait ~10-15 minutes. When finished, download **NetHunter-SM-J530FM-j5y17lte-OneUI9-TWRP.zip** from the **Artifacts** section.

## 2. Flash Safely in TWRP (Preserving Magisk Root)
1. Copy **NetHunter-SM-J530FM-j5y17lte-OneUI9-TWRP.zip** and your **Magisk.zip** (or Magisk APK renamed to `.zip`) onto your phone or microSD card.
2. Boot into **TWRP Recovery** (Volume Up + Home + Power).
3. **MANDATORY:** Tap **Backup** -> check **Boot** -> swipe to create a boot backup first.
4. Tap **Install** -> select **NetHunter-SM-J530FM-j5y17lte-OneUI9-TWRP.zip** -> swipe to flash.
5. Tap **Install** -> select **Magisk.zip** right after (this ensures Magisk root stays patched in ramdisk).
6. Tap **Wipe Dalvik/ART Cache** (optional) -> **Reboot System**.

## 3. Install Kali NetHunter App & Chroot
1. Install **NetHunter Store** from https://store.nethunter.com
2. Inside NetHunter Store, install **NetHunter**, **NetHunter Terminal**, and **NetHunter KeX**.
3. Open **NetHunter** -> grant **Magisk Superuser** permission -> open **Kali Chroot Manager** -> install **Minimal** or **Full** Kali arm64 chroot.
