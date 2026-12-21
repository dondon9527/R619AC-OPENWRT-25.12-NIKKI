#!/usr/bin/env bash
set -Eeuo pipefail

echo "======================================"
echo "R619AC Nikki + OpenClash Feed Setup"
echo "======================================"

cd openwrt

# Nikki is maintained in a separate OpenWrt feed; register it before updating feeds.
if ! grep -q '^src-git nikki ' feeds.conf.default; then
    echo 'src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main' >> feeds.conf.default
fi

# SmartDNS and its LuCI app are already provided by the official
# OpenWrt packages and luci feeds. Do not add the upstream application
# repositories as feeds: their repository roots are not feed-index compatible.

echo "[1/6] Updating feeds"
./scripts/feeds update -a

echo "[2/6] Installing only required feed packages"
# Avoid installing every optional package from all feeds. Some unrelated
# packages currently introduce Kconfig recursive dependencies (e.g. weechat).
REQUIRED_FEEDS=(
    nikki
    luci-app-nikki
    luci-i18n-nikki-zh-cn
    mihomo-meta
    luci
    luci-ssl
    luci-compat
    bash
    ruby
    ruby-yaml
    unzip
    wget-ssl
    smartdns
    luci-app-smartdns
    luci-i18n-smartdns-zh-cn
    miniupnpd-nftables
    luci-app-upnp
    luci-i18n-upnp-zh-cn
    ddns-scripts
    ddns-scripts-services
    luci-app-ddns
    luci-i18n-ddns-zh-cn
)

AVAILABLE="$(./scripts/feeds list | awk '{print $1}')"
for pkg in "${REQUIRED_FEEDS[@]}"; do
    if ! grep -Fxq "$pkg" <<< "$AVAILABLE"; then
        echo "[ERROR] Required feed package not found: $pkg"
        exit 1
    fi
    ./scripts/feeds install "$pkg"
done

echo "[3/6] Checking Nikki feed packages"
NIKKI_PACKAGES="$(./scripts/feeds list -r nikki | awk '{print $1}')"
for pkg in nikki luci-app-nikki luci-i18n-nikki-zh-cn mihomo-meta; do
    if grep -Fxq "$pkg" <<< "$NIKKI_PACKAGES"; then
        echo "[OK] Nikki package: $pkg"
    else
        echo "[ERROR] Missing Nikki package: $pkg"
        exit 1
    fi
done

echo "[4/6] Resolve Mihomo Kconfig conflict"
# The upstream alpha/meta packages mutually declare CONFLICTS, which
# generates recursive Kconfig dependencies on this OpenWrt branch.
# This firmware selects mihomo-meta only, so remove the reciprocal Kconfig
# conflict declarations while keeping the package variants separate.
sed -i '/^[[:space:]]*CONFLICTS:=mihomo-alpha[[:space:]]*$/d' package/feeds/nikki/mihomo-meta/Makefile
sed -i '/^[[:space:]]*CONFLICTS:=mihomo-meta[[:space:]]*$/d' package/feeds/nikki/mihomo-alpha/Makefile
grep -q 'Package/mihomo-meta' package/feeds/nikki/mihomo-meta/Makefile
grep -q 'Package/mihomo-alpha' package/feeds/nikki/mihomo-alpha/Makefile

echo "[5/6] Downloading official OpenClash source"
OPENCLASH_DIR="package/luci-app-openclash"
if [ -e "$OPENCLASH_DIR" ]; then
    rm -rf "$OPENCLASH_DIR"
fi
git clone --depth 1 https://github.com/vernesong/OpenClash.git "$OPENCLASH_DIR"
if [ ! -f "$OPENCLASH_DIR/luci-app-openclash/Makefile" ]; then
    echo "[ERROR] Official OpenClash package Makefile not found"
    exit 1
fi

echo "[6/6] Installing LuCI CPU frequency control app"
CPUFREQ_DIR="package/luci-app-cpufreq"
if [ -e "$CPUFREQ_DIR" ]; then
    rm -rf "$CPUFREQ_DIR"
fi
git clone --depth 1 https://github.com/openwrt-xiaomi/luci-app-cpufreq.git "$CPUFREQ_DIR"
if [ ! -f "$CPUFREQ_DIR/Makefile" ]; then
    echo "[ERROR] luci-app-cpufreq Makefile not found"
    exit 1
fi

echo "[OK] CPU frequency control app source downloaded"
echo "Note: this app only controls kernel-exposed CPU frequency/governor settings; it does not unlock hardware overclocking."
