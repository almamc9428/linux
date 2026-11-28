#!/usr/bin/env bash
# Structural validation of the built ISO (needs xorriso).
set -uo pipefail
ISO="${1:-out/very-tuff-linux-amd64.iso}"
fail=0
ok()  { echo "  [OK]   $*"; }
bad() { echo "  [FAIL] $*"; fail=1; }

[ -s "$ISO" ] || { echo "ISO not found: $ISO"; exit 1; }
command -v xorriso >/dev/null || { echo "xorriso missing (apt install xorriso)"; exit 1; }

echo "== Validating $ISO ($(du -h "$ISO" | cut -f1)) =="

ET="$(xorriso -indev "$ISO" -report_el_torito plain 2>&1)"
echo "$ET" | grep -qi 'BIOS' && ok "El Torito BIOS boot entry" || bad "no BIOS boot entry"
echo "$ET" | grep -qi 'UEFI' && ok "El Torito UEFI boot entry" || bad "no UEFI boot entry"

SA="$(xorriso -indev "$ISO" -report_system_area plain 2>&1)"
echo "$SA" | grep -qiE 'MBR|GPT' && ok "Hybrid MBR/GPT present (USB bootable)" || bad "no hybrid system area"

LS="$(xorriso -indev "$ISO" -find / -type f 2>/dev/null)"
echo "$LS" | grep -q '/live/filesystem.squashfs' && ok "live/filesystem.squashfs" || bad "squashfs missing"
echo "$LS" | grep -qE '/live/vmlinuz' && ok "kernel (vmlinuz)" || bad "kernel missing"
echo "$LS" | grep -qE '/live/initrd' && ok "initrd" || bad "initrd missing"
echo "$LS" | grep -qiE '/boot/grub/grub.cfg' && ok "GRUB config" || bad "grub.cfg missing"
echo "$LS" | grep -qiE '/EFI/boot/bootx64.efi' && ok "EFI bootx64.efi" || bad "EFI loader missing"

if [ -f "${ISO}.sha256" ]; then
    (cd "$(dirname "$ISO")" && sha256sum -c "$(basename "$ISO").sha256") && ok "sha256 matches" || bad "sha256 mismatch"
fi

[ $fail -eq 0 ] && echo "== ALL CHECKS PASSED ==" || { echo "== SOME CHECKS FAILED =="; exit 1; }
