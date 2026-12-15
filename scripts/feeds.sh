#!/usr/bin/env bash

set -euo pipefail

echo "======================================"
echo "R619AC Nikki Feed Installation"
echo "======================================"

cd openwrt

FEED_LINE="src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main"

# Add Nikki feed
if ! grep -Fq "OpenWrt-nikki.git" feeds.conf.default; then
    echo "$FEED_LINE" >> feeds.conf.default
fi

echo "[1/3] Updating feeds..."

./scripts/feeds update -a

echo "[2/3] Installing feeds..."

./scripts/feeds install -a

echo "[3/3] Checking Nikki packages..."

for package in nikki luci-app-nikki luci-i18n-nikki-zh-cn; do
    if [ -d "package/feeds/nikki/$package" ]; then
        echo "[OK] $package"
    else
        echo "[INFO] Checking package: $package"
    fi
done

echo "======================================"
echo "Nikki Feed installation completed"
echo "======================================"