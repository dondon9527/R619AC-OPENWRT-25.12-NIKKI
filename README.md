# R619AC OpenWrt 25.12.6 Full Firmware

## Device
- Model: P&W R619AC 128M
- SoC: Qualcomm IPQ4019
- Target: ipq40xx/generic
- Package architecture: arm_cortex-a7_neon-vfpv4
- Flash: 128MB NAND; RAM: 512MB

## Build
- Base: official OpenWrt 25.12.6
- Package manager: APK
- Build: GitHub Actions
- Default LAN address: 192.168.1.1
- Filesystem: SquashFS

## Included
- Nikki + Mihomo Meta (compiled from source for the OpenWrt target architecture)
- OpenClash LuCI app (Mihomo core is managed separately by OpenClash)
- Chinese LuCI and Nikki translation
- Argon theme
- SmartDNS
- UPnP
- DDNS
- SSH access

## Build and download
1. Open the repository Actions page.
2. Run **R619AC OpenWrt 25.12.6 Full Firmware**.
3. Wait for the build and ARM ELF verification to finish.
4. Download the firmware from the workflow artifact or the automatically published Release.

## Important notes
- Select only the **128M** R619AC image. Do not flash the 64M image.
- Back up the current configuration and keep a recovery method available before upgrading.
- Nikki and OpenClash are both included, but do not enable their transparent-proxy services at the same time. Their firewall, routing and DNS rules can conflict.
- OpenClash may need to download its own core after installation/first launch. Nikki's Mihomo core is built for the router's OpenWrt ARM target and is checked as ELF32/ARM during CI.
- Verify the image filename and SHA256 before flashing.
