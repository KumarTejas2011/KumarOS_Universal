# KumarOS Universal — ARM64 userspace builder

This repository builds a **Debian 12 (Bookworm) ARM64 root filesystem** with a lightweight desktop and hardware diagnostics.

## Important limitation

This is a userspace/root-filesystem build, **not a universal bootable firmware image**. ARM64 TV boxes use different boot ROMs, bootloaders, kernels, device trees, storage layouts and drivers. This project deliberately does not overwrite a device bootloader, kernel, partition table or internal storage.

For the Airtel HY0001, treat MediaTek STB as a provisional platform clue only. The image is not confirmed to boot on that box. Keep the original Android firmware intact until a device-specific boot path has been verified.

## Included

- Debian Bookworm ARM64 userspace
- Openbox, LightDM, PCManFM, LXTerminal
- Chromium (Debian package, if available in configured repositories)
- NetworkManager, wireless tools and basic network utilities
- Hardware report utility (`kumaros-hw-report`)
- First-boot account setup: password, numeric password/PIN, or passwordless account
- Optional zram setup when the running kernel supports it

## Build

Run the GitHub Actions workflow **Build KumarOS Universal ARM64**. It creates:
- `kumaros-universal-arm64-rootfs.tar.xz`
- `kumaros-universal-arm64-rootfs.zip`
- `kumaros-build-manifest.txt`

The workflow uses Debian debootstrap in a GitHub-hosted Ubuntu runner with QEMU user emulation.

## After extracting the rootfs

The archive contains the root filesystem tree. It must be paired with a compatible kernel, modules, DTB, boot configuration and device-specific boot method before it can boot on physical hardware.

## Security notes

- Passwordless login is intentionally opt-in and insecure; use only in a trusted environment.
- The PIN option is implemented as the account password, not a separate hardware-backed PIN system.
- A generated hardware report may contain serial numbers, MAC addresses, UUIDs, network names and other identifiers. Review and redact it before sharing.
