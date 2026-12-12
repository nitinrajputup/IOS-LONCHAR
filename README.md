# iPhone 18 OS — Vivo V2225 Bring-up Workspace

**Status: device bring-up preparation, NOT a flashable ROM.**

Target confirmed from user:
- Product: vivo Y56 5G
- Model: V2225
- Platform/board reported in public device records: MT6833 / k6833v1_64_k419
- Android version reported by owner: Android 15
- RAM/storage: 8 GB (+8 GB extended) / 128 GB

## Important
This repository deliberately does not generate or flash boot/vendor/system images.
A matching Vivo V2225 device tree, kernel source/config, proprietary vendor blobs,
partition map, boot chain details and a verified bootloader-unlock path are not
currently established. A generic MT6833 DTS is not a substitute for the V2225
device tree. Do not flash files from another model.

## Phase 1 — collect exact device data
1. Enable Developer options and USB debugging.
2. Connect phone to a computer with Android Platform Tools installed.
3. Run `scripts/collect-device-info.sh` (Linux/macOS) or the commands in
   `scripts/windows-commands.txt`.
4. Save the resulting `device-info.txt` privately. Remove serial numbers,
   IMEI, IMSI, phone number and account identifiers before sharing.

The script reads public Android properties only. It does not root, unlock,
write partitions, or change the phone.

## Phase 2 — required source material
- Exact V2225 stock firmware package matching the installed build and region.
- Matching boot/vendor_boot/init_boot/dtbo/vbmeta images and partition metadata.
- Vivo/MediaTek kernel source matching the firmware kernel release.
- Device-specific DTS/DTSI, defconfig, modules and vendor configuration.
- Proprietary blobs extracted from the same firmware.
- Verified, supported bootloader unlock and recovery/restore procedure.

## Build status
The GitHub Actions workflow validates the workspace and device profile only.
It is not an Android ROM build. A full AOSP/ROM build must not be enabled until
the device-specific source and boot chain are verified.
