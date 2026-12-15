#!/usr/bin/env bash

set -euo pipefail

echo "=========================================="
echo "R619AC 128M OpenWrt Build Check"
echo "=========================================="

cd openwrt

CONFIG=".config"

if [ ! -f "$CONFIG" ]; then
    echo "ERROR: .config not found!"
    exit 1
fi

# Required configuration
check_required() {
    local item="$1"

    if grep -qx "${item}=y" "$CONFIG"; then
        echo "[OK] $item"
    else
        echo "[ERROR] Missing: $item"
        exit 1
    fi
}

# Optional configuration
check_optional() {
    local item="$1"

    if grep -qx "${item}=y" "$CONFIG"; then
        echo "[OK] $item"
    else
        echo "[WARNING] Not enabled: $item"
    fi
}

echo ""
echo "===== Checking R619AC Device ====="

check_required CONFIG_TARGET_ipq40xx
check_required CONFIG_TARGET_ipq40xx_generic
check_required CONFIG_TARGET_ipq40xx_generic_DEVICE_p2w_r619ac-128m

echo ""
echo "===== Checking Nikki ====="

check_required CONFIG_PACKAGE_nikki
check_required CONFIG_PACKAGE_luci-app-nikki

check_optional CONFIG_PACKAGE_mihomo-meta

echo ""
echo "===== Checking Argon ====="

check_required CONFIG_PACKAGE_luci-theme-argon

echo ""
echo "===== Checking SmartDNS ====="

check_required CONFIG_PACKAGE_smartdns
check_required CONFIG_PACKAGE_luci-app-smartdns

echo ""
echo "===== Checking UPnP ====="

check_required CONFIG_PACKAGE_luci-app-upnp

check_optional CONFIG_PACKAGE_miniupnpd-nftables

echo ""
echo "===== Checking DDNS ====="

check_required CONFIG_PACKAGE_ddns-scripts
check_required CONFIG_PACKAGE_luci-app-ddns

echo ""
echo "===== Checking Firewall ====="

check_required CONFIG_PACKAGE_firewall4
check_required CONFIG_PACKAGE_kmod-tun
check_required CONFIG_PACKAGE_kmod-nft-tproxy

echo ""
echo "=========================================="
echo "R619AC configuration check completed!"
echo "=========================================="