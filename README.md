# R619AC OpenWrt 25.12.6 Nikki Firmware

## Device

- Device: P&W R619AC 128M
- CPU: Qualcomm IPQ4019
- Target: ipq40xx/generic
- Architecture: arm_cortex-a7_neon-vfpv4
- Flash: 128MB NAND
- RAM: 512MB

## Build

- OpenWrt: 25.12.6
- Package manager: APK
- Build system: GitHub Actions
- Filesystem: SquashFS

## Included packages

- Nikki
- Mihomo Meta
- LuCI Nikki Chinese translation
- Argon Theme
- SmartDNS
- UPnP
- DDNS

## Build instructions

1. Open GitHub repository.
2. Select Actions.
3. Select R619AC OpenWrt 25.12.6 Full Firmware.
4. Click Run workflow.
5. Wait for compilation.
6. Download firmware artifact.

## Firmware target

ipq40xx/generic

Device profile:

p2w_r619ac-128m

## Important

Always verify the firmware filename and SHA256.

Do not flash firmware intended for R619AC 64M.

Back up the original firmware before upgrading.