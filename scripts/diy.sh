#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo "R619AC Argon Theme Installation"
echo "======================================"

# Enter OpenWrt source directory
cd openwrt

# Argon official repository
ARGON_DIR="package/luci-theme-argon"
ARGON_REPO="https://github.com/jerrykuku/luci-theme-argon.git"
ARGON_TAG="v3.2.1"

# Remove old incomplete source if present
if [ -d "$ARGON_DIR" ] && [ ! -d "$ARGON_DIR/.git" ]; then
    rm -rf "$ARGON_DIR"
fi

# Download Argon
if [ ! -d "$ARGON_DIR/.git" ]; then
    git clone \
        --depth 1 \
        --branch "$ARGON_TAG" \
        "$ARGON_REPO" \
        "$ARGON_DIR"
fi

# Verify source
if [ ! -f "$ARGON_DIR/Makefile" ]; then
    echo "ERROR: Argon Makefile not found!"
    exit 1
fi

echo "======================================"
echo "Argon Theme installed successfully"
echo "Version: $ARGON_TAG"
echo "======================================"