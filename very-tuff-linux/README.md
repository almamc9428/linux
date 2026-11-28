# Very Tuff Linux (IRON)

Debian 13 (trixie) x86_64 live ISO. XFCE styled like Windows 11 (centered taskbar), dark theme, neon red/purple.
Hybrid ISO: BIOS + UEFI, boots from CD/VM/USB.

## Build (easiest: Docker, any Linux/WSL2)

    cd very-tuff-linux
    chmod +x build.sh scripts/*.sh
    ./build.sh

On Debian/Ubuntu without Docker: `sudo ./build.sh`

Output: `out/very-tuff-linux-amd64.iso` (+ `.sha256`, `build.log`). Takes 15-40 min, needs ~15 GB free disk.

## Test

    scripts/test-qemu.sh bios
    scripts/test-qemu.sh uefi

VirtualBox: New VM > Linux / Debian (64-bit), 4 GB RAM, enable EFI optional, Graphics Controller VMSVGA, mount ISO.

USB: `sudo dd if=out/very-tuff-linux-amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync` (double-check sdX!).

## Live login
Auto-login user `tuff`. Password (for sudo / lock screen): `live`.

## Layout
- `auto/` live-build config (distro, bootloaders, boot params, ISO name)
- `config/package-lists/` packages
- `config/hooks/live/` chroot setup (theme recolor, os-release, Firefox policy)
- `config/includes.chroot/` files copied into the OS (panel, theme settings, wallpaper, LightDM, MangoHud)
- `scripts/` build, validate, QEMU test

## If build fails
- Bootloader error: `BOOTLOADERS="syslinux,grub-efi" ./build.sh` (BIOS falls back to syslinux).
- Missing package: check `out/build.log`, remove/rename it in `vtl.list.chroot`.
