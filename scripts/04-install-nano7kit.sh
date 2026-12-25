#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"
need_dir "$SRC_DIR/nano7kit"
need_mount
cd "$SRC_DIR/nano7kit"
./start nabase status --volume "$IPOD_VOLUME"
./start nabase backup --volume "$IPOD_VOLUME"
./start nabase add 'JS QuickJS' --volume "$IPOD_VOLUME"
./start nabase packages --volume "$IPOD_VOLUME"
