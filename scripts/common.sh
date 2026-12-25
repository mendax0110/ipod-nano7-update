#!/usr/bin/env bash
set -euo pipefail
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_FILE="$REPO_DIR/config/device.env"
if [[ -f "$CONFIG_FILE" ]]; then source "$CONFIG_FILE"; fi
: "${SRC_DIR:=$HOME/src}"
: "${IPSW:=$HOME/Downloads/iPod_1.0.4_37A40005.ipsw}"
: "${CUSTOM_MSE:=$HOME/Firmware-nano7-custom.MSE}"
: "${IPOD_VOLUME:=/media/$USER/IPOD}"
: "${NANO7_REVISION:=2012}"
need_dir() { [[ -d "$1" ]] || { echo "Missing directory: $1" >&2; exit 1; }; }
need_file() { [[ -f "$1" ]] || { echo "Missing file: $1" >&2; exit 1; }; }
need_mount() {
  mountpoint -q "$IPOD_VOLUME" || {
    echo "iPod not mounted at $IPOD_VOLUME" >&2
    echo "Check: lsblk -o NAME,LABEL,FSTYPE,MOUNTPOINTS" >&2
    exit 1
  }
}
