#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"
need_dir "$SRC_DIR/blueth4w"
need_file "$CUSTOM_MSE"
read -r -p "This flashes custom firmware. Type FLASH to continue: " answer
[[ "$answer" == FLASH ]] || exit 1
cd "$SRC_DIR/blueth4w"
sudo release/install.sh --mse "$CUSTOM_MSE"
