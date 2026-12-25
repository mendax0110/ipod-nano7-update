#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/common.sh"
need_mount
src="$IPOD_VOLUME/Apps/AllApps.pack"
dst="$IPOD_VOLUME/Library/AllApps.pack"
need_file "$src"
need_file "$IPOD_VOLUME/Apps/Executables/JS QuickJS.hbapp"
[[ -d "$IPOD_VOLUME/Library" ]] || { echo "Missing Library directory" >&2; exit 1; }
[[ ! -e "$dst" ]] || { echo "Refusing to overwrite $dst" >&2; exit 1; }
cp "$src" "$dst"
sync
cmp "$src" "$dst"
echo "Catalog copied and verified."
