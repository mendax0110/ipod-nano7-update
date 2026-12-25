# Tested setup

## Modern AirPods

- Project: https://github.com/kilo2071/blueth4w
- Device: 2012 iPod nano 7G (A1446)
- Stock input: firmware 1.0.4, build 37A40005
- Build: `scripts/01-build-blueth4w.sh`
- Flash: `scripts/02-flash-blueth4w.sh`
- -> modern AirPods pairing worked yeah!!!

## Homebrew apps

- Project: https://github.com/nfzerox/NanoApps
- Firmware: NanoApps 1.1.2, 2012 build
- Build all: menu option `9`; install all: option `1`.
- First install: select `2012`.
- Manual unmount and Home + Sleep/Wake restart to complete the installation.

## nano7kit / PocketJS

- Project: https://github.com/nfzerox/nano7kit
- Linux entry point: `./start` (not macOS-first `./install`).
- Backup, add QuickJS and copy packages: `scripts/04-install-nano7kit.sh`.
- This copies 26 package files into `/Apps/Data/PocketJS`.

### Catalog location fix

The NanoApps launcher did not list JS QuickJS because the catalog was only at `/Apps/AllApps.pack`.
Then copying it to `/Library/AllApps.pack` fixes the Home Screen listing:

```bash
cp "$IPOD_VOLUME/Apps/AllApps.pack" "$IPOD_VOLUME/Library/AllApps.pack"
sync
cmp "$IPOD_VOLUME/Apps/AllApps.pack" "$IPOD_VOLUME/Library/AllApps.pack"
```

After unmount and restart PocketJS apps are opened from within JS QuickJS.

## Backups and notes

- Data/music backup: `~/ipod-backup`
- nano7kit backup: `~/src/nano7kit/build/nanoapps-base-backups/`
- nano7kit file operations changed app/launcher files under `/Apps` and `/Library`; music in `iPod_Control` was not modified.
- nano7kit's NanoApps-base path has limited hardware testing; this setup was tested on one 2012 device.
