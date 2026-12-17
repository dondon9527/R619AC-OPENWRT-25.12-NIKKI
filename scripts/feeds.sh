#!/usr/bin/env bash
set -Eeuo pipefail

echo "======================================"
echo "R619AC Nikki + OpenClash Feed Setup"
echo "======================================"

cd openwrt

FEED_LINE="src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main"
if ! grep -Fq "OpenWrt-nikki.git" feeds.conf.default; then
    echo "$FEED_LINE" >> feeds.conf.default
fi

echo "[1/5] Updating OpenWrt feeds"
./scripts/feeds update -a

echo "[2/5] Installing OpenWrt feeds"
./scripts/feeds install -a

echo "[3/5] Checking Nikki feed"
NIKKI_PACKAGES="$(./scripts/feeds list -r nikki | awk '{print $1}')"
for pkg in nikki luci-app-nikki luci-i18n-nikki-zh-cn mihomo-meta; do
    if printf '%s\n' "$NIKKI_PACKAGES" | grep -Fxq "$pkg"; then
        echo "[OK] Nikki package: $pkg"
    else
        echo "[ERROR] Missing Nikki package: $pkg"
        exit 1
    fi
done

echo "[4/5] Downloading official OpenClash source"
OPENCLASH_DIR="package/luci-app-openclash"
if [ -e "$OPENCLASH_DIR" ]; then
    rm -rf "$OPENCLASH_DIR"
fi
git clone --depth 1 https://github.com/vernesong/OpenClash.git "$OPENCLASH_DIR"

if [ ! -f "$OPENCLASH_DIR/luci-app-openclash/Makefile" ]; then
    echo "[ERROR] Official OpenClash package Makefile not found"
    exit 1
fi

echo "[5/5] OpenClash source verified"
echo "======================================"
echo "Nikki and OpenClash sources are ready"
echo "======================================"
