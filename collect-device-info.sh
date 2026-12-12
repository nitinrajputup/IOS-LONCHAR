#!/usr/bin/env bash
set -euo pipefail
command -v adb >/dev/null 2>&1 || { echo "adb not found. Install Android Platform Tools."; exit 1; }
adb get-state >/dev/null
OUT="${1:-device-info.txt}"
{
  echo "=== PUBLIC DEVICE PROPERTIES (review before sharing) ==="
  for key in \
    ro.product.manufacturer ro.product.brand ro.product.model \
    ro.product.device ro.product.name ro.product.board \
    ro.board.platform ro.hardware ro.build.version.release \
    ro.build.version.sdk ro.build.display.id ro.build.version.incremental \
    ro.build.fingerprint ro.build.version.security_patch \
    ro.boot.hardware ro.boot.slot_suffix ro.build.ab_update \
    ro.product.cpu.abi ro.bootimage.build.fingerprint; do
      printf "%s=" "$key"
      adb shell getprop "$key" | tr -d '\r'
  done
  echo
  echo "=== KERNEL ==="
  adb shell uname -a
  echo
  echo "=== PARTITION NAMES (read-only sysfs view; may be restricted) ==="
  adb shell 'ls -1 /dev/block/by-name 2>/dev/null || true'
} > "$OUT"
echo "Saved $OUT. Review and redact identifiers before sharing."
