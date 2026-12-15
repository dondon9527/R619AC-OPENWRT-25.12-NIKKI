#!/usr/bin/env bash

set -Eeuo pipefail

echo "======================================"
echo "R619AC 128M Configuration Check"
echo "======================================"

cd openwrt

CONFIG=".config"

if [ ! -f "$CONFIG" ]; then
    echo "ERROR: .config not found"
    exit 1
fi

check_required() {
    local item="$1"

    if grep -qx "${item}=y" "$CONFIG"; then
        echo "[OK] $item"
    else
        echo "[ERROR] Missing: $item"
        exit 1
    fi
}

echo ""
echo "===== Device ====="

check_required CONFIG_TARGET_ipq40xx
check_required CONFIG_TARGET_ipq40xx_generic
check_required CONFIG_TARGET_ipq40xx_generic_DEVICE_p2w_r619ac-128m

echo ""
echo "===== LuCI ====="

check_required CONFIG_PACKAGE_luci
check_required CONFIG_PACKAGE_luci-base

echo ""
echo "===== Nikki ====="

check_required CONFIG_PACKAGE_nikki
check_required CONFIG_PACKAGE_luci-app-nikki

# Chinese translation is optional during firmware build.
if grep -qx 'CONFIG_PACKAGE_luci-i18n-nikki-zh-cn=y' "$CONFIG"; then
    echo "[OK] Nikki Chinese translation"
else
    echo "[INFO] Nikki Chinese translation not built into firmware"
fi

check_required CONFIG_PACKAGE_mihomo-meta

echo ""
echo "===== Nikki Dependencies ====="

for pkg in \
    ca-bundle \
    curl \
    yq \
    firewall4 \
    ip-full \
    kmod-inet-diag \
    kmod-nft-socket \
    kmod-nft-tproxy \
    kmod-tun \
    kmod-dummy
do
    check_required "CONFIG_PACKAGE_$pkg"
done

echo ""
echo "===== Argon ====="

check_required CONFIG_PACKAGE_luci-theme-argon

echo ""
echo "===== SmartDNS ====="

check_required CONFIG_PACKAGE_smartdns
check_required CONFIG_PACKAGE_luci-app-smartdns

echo ""
echo "===== UPnP ====="

check_required CONFIG_PACKAGE_luci-app-upnp

echo ""
echo "===== DDNS ====="

check_required CONFIG_PACKAGE_ddns-scripts
check_required CONFIG_PACKAGE_luci-app-ddns

echo ""
echo "======================================"
echo "ALL REQUIRED CONFIGURATION CHECKS PASSED"
echo "======================================"