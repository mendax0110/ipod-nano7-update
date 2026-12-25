# iPod nano 7G — Ubuntu

My setup:

- 2012 iPod nano 7G (A1446), Ubuntu 24.04, blueth4w, NanoApps 1.1.2, nano7kit and PocketJS.

## Layout

```text
ipod-nano7-linux/
├── README.md
├── config/device.env.example
├── docs/tested-setup.md
└── scripts/
    ├── 00-prerequisites.sh
    ├── 01-build-blueth4w.sh
    ├── 02-flash-blueth4w.sh
    ├── 03-run-nanoapps.sh
    ├── 04-install-nano7kit.sh
    ├── 05-fix-app-catalog.sh
    └── 06-unmount-ipod.sh
```

## Use

```bash
cp config/device.env.example config/device.env
# Edit config/device.env if your paths differ.
```

Run scripts in order. NanoApps is interactive: choose **9** (Build all), then **1** (Install all apps), and select hardware revision **2012**.

## Projects used:

Many thanks to all the projects below which allowed me to give me old ipod a new life. :) 

- https://github.com/kilo2071/blueth4w
- https://github.com/CUB3D/ipod_sun
- https://github.com/nfzerox/NanoApps
- https://github.com/mrjakeshake/nano7kit
- https://github.com/lvgl/lvgl
- https://github.com/lwip-tcpip/lwip
- https://github.com/Mbed-TLS/mbedtls
- https://github.com/bellard/quickjs

## Quick view into the new UI
![Ipod](pictures/quickview.gif)
