#!/usr/bin/env bash
set -Eeuo pipefail

echo "======================================"
echo "R619AC 128M Firmware Configuration Check"
echo "======================================"

cd openwrt
CONFIG=".config"
[ -f "$CONFIG" ] || { echo "ERROR: .config not found"; exit 1; }

check_required() {
    local item="$1"
    if grep -qx "${item}=y" "$CONFIG"; then
        echo "[OK] $item"
    else
        echo "[ERROR] Missing: $item"
        exit 1
    fi
}

echo "===== Device ====="
check_required CONFIG_TARGET_ipq40xx
check_required CONFIG_TARGET_ipq40xx_generic
check_required CONFIG_TARGET_ipq40xx_generic_DEVICE_p2w_r619ac-128m

echo "===== LuCI ====="
check_required CONFIG_PACKAGE_luci
check_required CONFIG_PACKAGE_luci-base
check_required CONFIG_PACKAGE_luci-compat

echo "===== Nikki / Mihomo ====="
check_required CONFIG_PACKAGE_nikki
check_required CONFIG_PACKAGE_luci-app-nikki
check_required CONFIG_PACKAGE_mihomo-meta

echo "===== Nikki dependencies ====="
for pkg in ca-bundle curl yq firewall4 ip-full kmod-inet-diag kmod-nft-socket kmod-nft-tproxy kmod-tun kmod-dummy; do
    check_required "CONFIG_PACKAGE_$pkg"
done

echo "===== OpenClash ====="
check_required CONFIG_PACKAGE_luci-app-openclash
for pkg in bash ruby ruby-yaml unzip dnsmasq-full; do
    check_required "CONFIG_PACKAGE_$pkg"
done

echo "===== Other requested packages ====="
for pkg in luci-theme-argon smartdns luci-app-smartdns luci-app-upnp miniupnpd-nftables ddns-scripts ddns-scripts-services luci-app-ddns; do
    check_required "CONFIG_PACKAGE_$pkg"
done

echo "======================================"
echo "ALL REQUIRED CONFIGURATION CHECKS PASSED"
echo "======================================"
