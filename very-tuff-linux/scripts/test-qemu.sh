#!/usr/bin/env bash
# Boot the ISO in QEMU.  Usage: scripts/test-qemu.sh [bios|uefi] [iso]
set -euo pipefail
MODE="${1:-bios}"
ISO="${2:-out/very-tuff-linux-amd64.iso}"
ARGS=(-m 4G -smp 4 -cdrom "$ISO" -boot d -vga virtio -display gtk -device intel-hda -device hda-duplex -nic user,model=virtio-net-pci)
[ -w /dev/kvm ] && ARGS+=(-enable-kvm -cpu host)

if [ "$MODE" = "uefi" ]; then
    for f in /usr/share/OVMF/OVMF_CODE_4M.fd /usr/share/OVMF/OVMF_CODE.fd /usr/share/edk2/ovmf/OVMF_CODE.fd /usr/share/qemu/OVMF.fd; do
        [ -f "$f" ] && { ARGS+=(-drive if=pflash,format=raw,readonly=on,file="$f"); break; }
    done
fi
exec qemu-system-x86_64 "${ARGS[@]}"
