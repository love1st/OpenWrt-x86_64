#!/bin/bash
set -e

# 1. Configure default LAN IP if overridden
LAN_IP="${LAN_IP:-192.168.1.1}"
if [ -f package/base-files/files/bin/config_generate ] && [ "$LAN_IP" != "192.168.1.1" ]; then
  sed -i "s/192\.168\.1\.1/$LAN_IP/g" package/base-files/files/bin/config_generate
fi

# 2. Ensure ALL ddns-scripts provider packages from the feed are enabled
if [ -f feeds/packages/net/ddns-scripts/Makefile ]; then
  for pkg in $(grep -oE 'BuildPackage,ddns-scripts[^)]*' feeds/packages/net/ddns-scripts/Makefile | cut -d',' -f2); do
    if ! grep -q "^CONFIG_PACKAGE_${pkg}=y" .config; then
      echo "CONFIG_PACKAGE_${pkg}=y" >> .config
    fi
  done
fi

# 3. Pre-download OpenClash Meta (mihomo) core and Geo databases for x86_64
mkdir -p files/etc/openclash/core

CORE_URL="https://raw.githubusercontent.com/vernesong/OpenClash/core/master/meta/clash-linux-amd64.tar.gz"
if curl -fsSL --retry 3 "$CORE_URL" -o /tmp/clash-meta.tar.gz && tar -tzf /tmp/clash-meta.tar.gz >/dev/null 2>&1; then
  tar -xzf /tmp/clash-meta.tar.gz -C /tmp
  mv /tmp/clash files/etc/openclash/core/clash_meta
  chmod 0755 files/etc/openclash/core/clash_meta
  rm -f /tmp/clash-meta.tar.gz
  echo "Pre-installed OpenClash Meta core into files/etc/openclash/core/clash_meta"
else
  echo "Warning: Failed to pre-download OpenClash Meta core."
fi

download_geo() {
  local url="$1"
  local dest="$2"
  if curl -fsSL --retry 3 "$url" -o "${dest}.tmp" && [ -s "${dest}.tmp" ]; then
    mv "${dest}.tmp" "$dest"
    echo "Pre-installed $dest"
  else
    rm -f "${dest}.tmp"
    echo "Warning: Failed to pre-download $dest"
  fi
}

download_geo "https://raw.githubusercontent.com/alecthw/mmdb_china_ip_list/release/lite/Country.mmdb" "files/etc/openclash/Country.mmdb"
download_geo "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geoip.dat" "files/etc/openclash/GeoIP.dat"
download_geo "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geosite.dat" "files/etc/openclash/GeoSite.dat"
download_geo "https://github.com/xishang0128/geoip/releases/latest/download/GeoLite2-ASN.mmdb" "files/etc/openclash/ASN.mmdb"
