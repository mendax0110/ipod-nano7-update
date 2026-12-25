#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"
device="${1:-}"
if [[ -z "$device" ]]; then
  echo "Usage: $0 /dev/sdX1"
  lsblk -o NAME,LABEL,FSTYPE,MOUNTPOINTS
  exit 2
fi
[[ -b "$device" ]] || { echo "Not a block device: $device" >&2; exit 1; }
udisksctl unmount -b "$device"
echo "Unplug, then restart with Home + Sleep/Wake."
