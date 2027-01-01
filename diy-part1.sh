#!/bin/bash
set -e

# Add Passwall feeds at the top of feeds.conf.default
sed -i '1i src-git passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main' feeds.conf.default
sed -i '1i src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main' feeds.conf.default

# Sparse-clone OpenClash (luci-app-openclash only) into package/
rm -rf package/luci-app-openclash /tmp/openclash-repo
git clone --depth=1 --filter=blob:none --sparse https://github.com/vernesong/OpenClash.git /tmp/openclash-repo
git -C /tmp/openclash-repo sparse-checkout set luci-app-openclash
mv /tmp/openclash-repo/luci-app-openclash package/luci-app-openclash
rm -rf /tmp/openclash-repo
