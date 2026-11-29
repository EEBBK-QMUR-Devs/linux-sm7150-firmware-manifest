#!/bin/sh
# 用法: sudo ./fetch-vendor-firmware.sh /dev/sde4 [目标目录]
set -e
DEV=${1:-/dev/sde4}
DST=${2:-/lib/firmware/qcom/sm7150/eebbk/h1300}
MNT=$(mktemp -d)
mount -t vfat -o ro "$DEV" "$MNT"
mkdir -p "$DST"
cp "$MNT"/image/adsp.mdt "$MNT"/image/adsp.b* \
   "$MNT"/image/modem.mdt "$MNT"/image/modem.b* \
   "$MNT"/image/modemuw.jsn "$MNT"/image/wlanmdsp.mbn "$DST"/
sync
umount "$MNT"
rmdir "$MNT"
ls -l "$DST" | head
