# ImmortalWrt x86_64 Cloud Build

GitHub Actions workflow for compiling **ImmortalWrt** (`x86_64`, BIOS + UEFI + VM disk images) with:
- **Passwall** (full components: Xray, sing-box, Hysteria, NaiveProxy, Shadowsocks-Rust, SSR, Shadow-TLS, SmartDNS, Geoview, Geodata)
- **OpenClash** (with pre-installed Meta/mihomo core & Geo databases)
- **Dynamic DNS** (`luci-app-ddns` + all `ddns-scripts-*` provider packages + IPv6 support)
- **x86 Utilities & Theme**: `luci-theme-argon`, `luci-app-ttyd`, `luci-app-upnp`, `luci-app-wol`, `luci-app-cpufreq`, `autocore`, `openssh-sftp-server`, `parted`, `resize2fs`, `cfdisk`, Intel/Realtek (`r8125`/`r8126`/`r8127`)/VM NIC drivers
- **Build Optimizations**: `ccache` + `dl/` GitHub Actions cache + weekly Sunday 03:00 CST scheduled build

> Note: Passwall and OpenClash can coexist in the firmware, but only enable one transparent proxy at a time during daily use.

## Outputs
- BIOS images: `*-combined.img.gz` / `*-squashfs-combined.img.gz`
- UEFI images: `*-combined-efi.img.gz` / `*-squashfs-combined-efi.img.gz`
- Virtual machine images: `*.qcow2`, `*.vmdk`, `*.vhdx`
