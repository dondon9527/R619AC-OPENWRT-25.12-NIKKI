#!/usr/bin/env bash
set -Eeuo pipefail

echo "======================================"
echo "R619AC 128M Firmware Configuration Check"
echo "======================================"

OPENCLASH_CORE="files/etc/openclash/core/clash_meta"
if [ ! -x "$OPENCLASH_CORE" ]; then
    echo "[ERROR] OpenClash Meta ARMv7 core missing from firmware overlay"
    exit 1
fi
readelf -h "$OPENCLASH_CORE" | grep -q 'Class:.*ELF32'
readelf -h "$OPENCLASH_CORE" | grep -q 'Machine:.*ARM'
echo "[OK] OpenClash Meta core: ELF32 ARMv7"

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

echo "===== LuCI / Chinese ====="
check_required CONFIG_PACKAGE_luci
check_required CONFIG_PACKAGE_luci-base
check_required CONFIG_PACKAGE_luci-compat
check_required CONFIG_LUCI_LANG_zh_Hans

echo "===== Nikki / Mihomo ====="
check_required CONFIG_PACKAGE_nikki
check_required CONFIG_PACKAGE_luci-app-nikki
check_required CONFIG_PACKAGE_luci-i18n-nikki-zh-cn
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

echo "===== Other requested packages and translations ====="
for pkg in luci-theme-argon smartdns luci-app-smartdns luci-i18n-smartdns-zh-cn luci-app-upnp luci-i18n-upnp-zh-cn miniupnpd-nftables ddns-scripts ddns-scripts-services luci-app-ddns luci-i18n-ddns-zh-cn; do
    check_required "CONFIG_PACKAGE_$pkg"
done

echo "======================================"
echo "ALL REQUIRED CONFIGURATION CHECKS PASSED"
echo "======================================"
