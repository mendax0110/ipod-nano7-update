#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"
need_dir "$SRC_DIR/blueth4w"
need_file "$IPSW"
cd "$SRC_DIR/blueth4w"
unzip -t "$IPSW"
IPOD_SUN_USE_PREBUILT_SHELLCODE=1 release/build.sh \
  --ipsw "$IPSW" --out "$CUSTOM_MSE"
sha256sum "$CUSTOM_MSE"
