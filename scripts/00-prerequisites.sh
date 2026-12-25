#!/usr/bin/env bash
set -euo pipefail
sudo apt update
sudo apt install -y git python3 python3-venv python3-pip build-essential \
  clang lld cmake pkg-config libusb-1.0-0-dev libfontconfig1-dev \
  fontforge unzip rsync
mkdir -p "$HOME/src"
