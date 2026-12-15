#!/usr/bin/env bash

set -Eeuo pipefail

echo "======================================"
echo "R619AC Nikki Feed Installation"
echo "======================================"

cd openwrt

FEED_LINE="src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main"

# Add Nikki feed only once
if ! grep -Fq "OpenWrt-nikki.git" feeds.conf.default; then
    echo "$FEED_LINE" >> feeds.conf.default
fi

echo "[1/4] Updating OpenWrt feeds"

./scripts/feeds update -a

echo "[2/4] Installing OpenWrt feeds"

./scripts/feeds install -a

echo "[3/4] Checking Nikki feed"

./scripts/feeds list -r nikki

echo "[4/4] Checking Nikki packages"

for pkg in nikki luci-app-nikki luci-i18n-nikki-zh-cn mihomo-meta; do
    if ./scripts/feeds list -r nikki | awk '{print $1}' | grep -Fxq "$pkg"; then
        echo "[OK] $pkg"
    else
        echo "[ERROR] Missing Nikki package: $pkg"
        exit 1
    fi
done

echo "======================================"
echo "Nikki feed installation completed"
echo "======================================"