# Very Tuff Linux (IRON)

A dark, gaming-focused Linux for x86_64 PCs. Debian 13 "trixie" with the XFCE desktop, styled with a neon red and purple look, a macOS-style dock, and a one-click **Optimize My PC** menu.

> **Status:** early build. It boots and runs on the author's test laptop, but some parts are untested (marked **experimental** below). If something breaks, see [Troubleshooting](#troubleshooting).

---

## Quick start

1. **Get the ISO.** Open the **Actions** tab of this repo, open the latest green run, and download the **very-tuff-linux** artifact. Unzip it. You need `very-tuff-linux-amd64.iso` (about 2.5-3 GB).
2. **Flash it to a USB stick** (8 GB or bigger, it gets **erased**):
   - Windows: [Rufus](https://rufus.ie). When it asks, choose **DD Image mode**.
   - Any system: [balenaEtcher](https://etcher.balena.io).
3. **Boot from the USB.** Restart and tap the boot-menu key: `F12` (Lenovo, Dell), `F9` (HP), `Esc` or `F2` (Asus, Acer). Pick your USB stick (the UEFI entry if there are two).
4. Choose the first menu entry (**Live system**). Do **not** pick "fail-safe": it turns off CPU cores and can freeze modern laptops.
5. First start from USB takes 1-2 minutes. It logs in on its own.

**Login:** user `tuff`, password `live`.
**Keyboard:** Hungarian (QWERTZ). **Time zone:** Europe/Budapest.

If it won't start, turn **Secure Boot off** in your BIOS.

---

## What you get

| | |
|---|---|
| Base | Debian 13 (trixie), x86_64 |
| Desktop | XFCE, dark theme, neon red and purple accents |
| Login screen | LightDM |
| Boot menu | GRUB (BIOS and UEFI, hybrid ISO) |
| Files | Thunar |
| Browser | Firefox (Mozilla's official build, falls back to Firefox ESR if their server is unreachable during the build) |
| Network | NetworkManager (Wi-Fi), Bluetooth (Blueman) |
| Graphics | Mesa, Vulkan, 32-bit libraries for Steam |
| Gaming | Steam, Lutris, Wine, Gamescope, GOverlay, MangoHud, GameMode |
| Sound | PipeWire |
| Memory | zram (compressed RAM), earlyoom, low-RAM tuning |

---

## The desktop

- **Top bar:** `V` button = Start menu on the left. Wi-Fi, Bluetooth, volume, battery and clock on the right.
- **Dock (bottom):** Firefox, Files, Terminal, Steam, Optimize My PC, Gaming Check, Task Manager, Trash. Icons zoom when you hover and bounce when an app opens. It hides when a window covers it and slides back when you touch the bottom edge.
- **Desktop icons:** This PC, Home, Trash, your USB drives, and shortcuts to the main apps.

### Change the dock
- **Add an app:** open it, right-click its dock icon, choose **Keep in Dock**. You can also drag an app from the desktop or Files onto the dock.
- **Remove an app:** drag its icon off the dock.
- **Size, zoom, theme, position:** right-click the dock > **Preferences**, or open **Dock Settings** from the Start menu.
- **Back to defaults:** Optimize My PC > **Dock: reset**.

### Move the top bar to the bottom
Optimize My PC > **Top bar: at the bottom** (and **at the top** to go back). The dock then hides until you touch the bottom edge so they don't overlap. *(Experimental: if the bar looks wrong, choose "at the top".)*

### Keyboard shortcuts
| Keys | Action |
|---|---|
| `Super` | Start menu |
| `Super + E` | Files |
| `Super + T` or `Ctrl + Alt + T` | Terminal |
| `Super + R` | Run an app |
| `Super + L` | Lock screen |
| `Ctrl + Shift + Esc` | Task Manager |
| `Print` | Screenshot |

---

## Optimize My PC

Open it from the Start menu, the dock or the desktop.

| Button | What it does |
|---|---|
| Clean junk | Clears cache, old logs, trash. Shows the MB freed. |
| Gaming mode ON / OFF | CPU on max speed, shadows off, fullscreen games skip desktop effects. |
| Battery saver | Slower CPU, longer battery. |
| Fast mode / Pretty mode | Turn dock zoom and window shadows off or on. |
| Lite mode ON / OFF | Turns the dock and effects off for the lowest RAM use (about 100 MB saved). |
| Keep my files on USB | Saves files and settings on the USB (see below). |
| Install to disk | Opens the installer (**experimental**). |
| Change password | Set a new login password. |
| Auto-login ON / OFF | Skip or show the login screen. |
| Top bar: top / bottom | Move the top bar. |
| Dock settings / Dock: reset | Customize or restore the dock. |
| Screens: external only / extend / laptop only | Choose how monitors are used. |
| Startup apps | Choose what opens at login. |
| See what is slow | Opens Task Manager. |
| Gaming check | Tests Vulkan, OpenGL, GameMode and MangoHud. |

---

## Screens

With an external monitor connected, the monitor becomes the main screen (capped at 1080p) and the laptop screen sits on its left. Plug or unplug a monitor and it re-arranges itself. Use **Screens: external only** if you want the laptop panel off.

---

## Gaming

1. Open **Gaming Check** once to confirm Vulkan and GameMode work.
2. In Steam: right-click a game > **Properties** > **Launch Options**, and paste:
   ```
   gamemoderun mangohud %command%
   ```
3. For Windows games: Steam > **Settings** > **Compatibility** > enable **Steam Play** (Proton).
4. Press `Shift + Right` `F12` to show or hide the MangoHud overlay (FPS, temperatures).
5. Turn on **Gaming mode** in Optimize My PC before you play. Close Firefox first on low-RAM PCs.

**NVIDIA graphics cards:** the ISO uses the open driver, which is slow for games. After installing, run `sudo apt install nvidia-driver`. AMD and Intel graphics work out of the box.

**Low-RAM PCs (4 GB):** use Lite mode, close Firefox before games, and stick to light games. Heavy modern games need 8 GB or more.

---

## Keep your files on the USB (persistence)

By default a live USB forgets everything when you restart. To keep your files, password, dock and settings:

1. Boot Very Tuff from the USB.
2. Open **Keep My Files on USB** (Start menu, desktop or Optimize My PC) and click **Set it up**.
3. Restart with the USB still in and pick the first menu entry.

It uses the empty space on the USB stick you booted from and never touches your computer's disk. If it says "Restart and run again", do that. Linux sometimes needs a reboot to see the new space.

Note: a USB set up this way is no longer a normal Windows drive. Windows can't read the saved-files partition.

---

## Install to disk (experimental)

**Install Very Tuff Linux** opens the Calamares installer. This part is **untested**. It changes disks, so:

- Try it in a virtual machine (VirtualBox or QEMU) before using it on a real computer.
- Back up everything first.
- Never pick a disk you aren't sure about.

---

## Troubleshooting

| Problem | Try this |
|---|---|
| USB doesn't show in the boot menu | Turn **Secure Boot off** in BIOS. Try another USB port, ideally USB 3. |
| Windows says "You need to format the disk" | Click **Cancel**. That's normal for a Linux USB. Formatting erases Very Tuff. |
| Frozen at the boot menu | Hold the power button 10 s and start again. The menu auto-boots after 5 s. |
| Black screen after the menu | At the menu press `e`, find the line starting with `linux`, add ` nomodeset` at the end, press `Ctrl + X`. |
| No sound | Open **Volume Control** (`pavucontrol`) and check the output device. |
| No Wi-Fi icon | Click the network icon in the top bar. In a virtual machine Wi-Fi shows as a wired plug. |
| Dock missing | Open a terminal and run `pkill plank; nohup plank >/dev/null 2>&1 &` |
| Top bar missing | `xfce4-panel -r` |
| Dock shows a gray box | `xfconf-query -c xfwm4 -p /general/use_compositing -s true` |
| Wrong screen is main | Optimize My PC > **Screens** options |
| Password forgotten (live USB) | It is `live` again after every restart (unless you set up persistence). |

---

## Build it yourself

The ISO is built by GitHub Actions on every push to `main` (and when you click **Run workflow**). See [`very-tuff-linux/README.md`](very-tuff-linux/README.md) for the project layout and local build steps (Docker, or WSL2 on Windows).

Short version:
```
cd very-tuff-linux
sudo ./build.sh
```
The ISO ends up in `very-tuff-linux/out/very-tuff-linux-amd64.iso`.

---

## Credits

Built on [Debian](https://www.debian.org), [live-build](https://wiki.debian.org/DebianLive), [XFCE](https://www.xfce.org), [Plank](https://launchpad.net/plank), the Arc GTK theme, Papirus icons, [Calamares](https://calamares.io), Mesa, MangoHud and GameMode. All of them keep their own licenses.
