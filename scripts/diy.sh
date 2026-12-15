#!/usr/bin/env bash

set -Eeuo pipefail

echo "======================================"
echo "R619AC Argon Theme Installation"
echo "======================================"

cd openwrt

ARGON_DIR="package/luci-theme-argon"
ARGON_REPO="https://github.com/jerrykuku/luci-theme-argon.git"

# Remove incomplete previous source
if [ -d "$ARGON_DIR" ] && [ ! -f "$ARGON_DIR/Makefile" ]; then
    rm -rf "$ARGON_DIR"
fi

# Clone official Argon repository
if [ ! -f "$ARGON_DIR/Makefile" ]; then
    git clone --depth 1 "$ARGON_REPO" "$ARGON_DIR"
fi

# Verify Argon source
if [ ! -f "$ARGON_DIR/Makefile" ]; then
    echo "ERROR: Argon Makefile not found"
    exit 1
fi

echo "[OK] Argon source downloaded"

echo "======================================"
echo "Argon installation completed"
echo "======================================"