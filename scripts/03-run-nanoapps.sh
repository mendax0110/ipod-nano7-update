#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"
need_dir "$SRC_DIR/NanoApps"
cd "$SRC_DIR/NanoApps"
echo "Choose 9 (Build all), then 1 (Install all apps). Select revision: $NANO7_REVISION."
exec ./start
