#!/usr/bin/env bash
# Runs as root inside Debian (container or host). Builds the ISO with live-build.
set -euo pipefail

SRC="$(cd "$(dirname "$0")/.." && pwd)"
BUILD="${BUILD_DIR:-/var/tmp/vtl-build}"
OUT="$SRC/out"
export DEBIAN_FRONTEND=noninteractive

[ "$(id -u)" -eq 0 ] || { echo "Run as root."; exit 1; }

echo "[IRON] Installing build tools..."
apt-get update
apt-get install -y --no-install-recommends \
    live-build debootstrap squashfs-tools xorriso mtools dosfstools \
    grub-pc-bin grub-efi-amd64-bin grub-common \
    rsync librsvg2-bin imagemagick ca-certificates xz-utils zstd cpio gnupg \
    debian-archive-keyring fonts-noto-core

rm -rf "$BUILD"
mkdir -p "$BUILD" "$OUT"
cp -a "$SRC/auto" "$SRC/config" "$BUILD/"
chmod +x "$BUILD"/auto/* "$BUILD"/config/hooks/live/*.hook.chroot \
         "$BUILD"/config/includes.chroot/usr/local/bin/* 2>/dev/null || true
cd "$BUILD"

echo "[IRON] Rendering branding assets..."
BG=config/includes.chroot/usr/share/backgrounds/verytuff
VT=config/includes.chroot/usr/share/verytuff
rsvg-convert -w 2560 -h 1440 "$BG/wallpaper.svg" -o "$BG/wallpaper.png"
rsvg-convert -w 256 -h 256 "$VT/logo.svg" -o "$VT/logo.png"
convert -size 640x480 xc:'#07070d' -depth 8 -type TrueColor PNG24:/tmp/vtl-splash.png

echo "[IRON] live-build config..."
lb config

# GRUB branding: copy stock templates, then customize.
mkdir -p config/bootloaders
cp -a /usr/share/live/build/bootloaders/. config/bootloaders/
for d in grub-pc grub-efi; do
    [ -d "config/bootloaders/$d" ] || continue
    cp /tmp/vtl-splash.png "config/bootloaders/$d/splash.png"
    for f in config/bootloaders/$d/*.cfg config/bootloaders/$d/*.in; do
        [ -f "$f" ] || continue
        sed -i \
            -e 's/Debian GNU\/Linux/Very Tuff Linux/g' \
            -e 's/Debian Live/Very Tuff Linux/g' \
            -e 's|menu_color_normal=.*|menu_color_normal=light-magenta/black|' \
            -e 's|menu_color_highlight=.*|menu_color_highlight=white/red|' \
            -e '/background_image/d' \
            -e '/insmod png/d' \
            "$f" || true
    done
    # no picture in the boot menu (it froze/glitched on some laptops);
    # auto-boot after 5 s so a stuck menu never blocks the first start
    [ -f "config/bootloaders/$d/config.cfg" ] && echo 'set timeout=5' >> "config/bootloaders/$d/config.cfg"
done

echo "[IRON] lb build (this takes 15-40 min)..."
lb build 2>&1 | tee "$OUT/build.log"

ISO="$(ls -1 ./*.iso 2>/dev/null | head -n1 || true)"
[ -n "$ISO" ] || { echo "No ISO produced. See out/build.log"; exit 1; }
cp -f "$ISO" "$OUT/very-tuff-linux-amd64.iso"
(cd "$OUT" && sha256sum very-tuff-linux-amd64.iso > very-tuff-linux-amd64.iso.sha256)
[ -n "${HOST_UID:-}" ] && chown -R "$HOST_UID:${HOST_GID:-$HOST_UID}" "$OUT" || true
echo "[IRON] DONE: $OUT/very-tuff-linux-amd64.iso"
