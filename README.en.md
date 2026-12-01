<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# ⚠️ WORK IN PROGRESS — TEST TEST TEST ⚠️

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

### Experimental project. Do not use as a production desktop.

</div>

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# icewm-q4os 32-bit

Lightweight **IceWM X11** desktop for **Q4OS basic / Debian 32-bit (i386)**,
derived from `labwc-q4os`. No Wayland, no heavy compositor: aimed at PCs with
**254 MB RAM** such as the Compaq Presario 700.

🇮🇹 [README italiano](README.md) · 🇬🇧 **English**

[![TEST](https://img.shields.io/badge/STATUS-WORK%20IN%20PROGRESS-facc15?style=for-the-badge&labelColor=111111)](https://github.com/reverseloop-dev/icewm-q4os-32bit)
[![Q4OS](https://img.shields.io/badge/Q4OS-basic%20i386-1e293b?style=flat-square)](https://q4os.org)
[![IceWM](https://img.shields.io/badge/IceWM-X11-3b82f6?style=flat-square)](https://ice-wm.org)
[![Nitrogen](https://img.shields.io/badge/Theme-Nitrogen%201.8-8b5cf6?style=flat-square)](https://www.opendesktop.org/s/Window-Managers/p/1018258)

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## 🟨⬛ TEST TEST TEST 🟨⬛

**Provisional README.** Test phase: instructions, names and behaviour may
change without notice.

<div align="center">

### 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Declared test machine

- **Compaq Presario 700**
- **254 MB RAM**
- **32-bit** CPU
- USB boot via **Plop Boot Manager**
- Q4OS basic 32-bit

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## ⚠️ 254 MB is very little

IceWM is much lighter than labwc, but **Xorg, Q4OS and a modern browser** can
still exhaust 254 MB. Treat this as a lab test.

- use `--minimal` (automatic below 500 MB);
- enable **zram**;
- **do not** install a browser, FreeTube or Noctalia;
- use `xterm`;
- expect swap, slowness and possible OOM.

Recommended command:

```sh
./install.sh --minimal --browser none --no-freetube --yes
```

Override:

```sh
ICEWM_Q4OS_FORCE_FULL=1 ./install.sh
```

<div align="center">

### 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Nitrogen theme

Default IceWM theme: **Nitrogen 1.8** by **jcsl and Marcus Moeller**,
inspired by KDE Oxygen.

- Page: https://www.opendesktop.org/s/Window-Managers/p/1018258
- License: **GPL-2**, `COPYING` included.
- Original XPM files are not modified.
- Wallpapers/icons follow the three project palettes: Nordic Cobalt (blue),
  Muted Crimson (red), Sage Emerald (green).

The installer also lets you pick the **IceWM skin**:

```sh
./install.sh --skin nitrogen   # default, classic Oxygen
./install.sh --skin win11      # Windows 11 flat, lightweight
./install.sh --skin win95      # win95-dark, third theme
```

`win95-dark` is the dark variant of the `win95` theme by **Christoffer
Tibell**: https://brottsie.eu/win95-dark/ — upstream has no license file;
files are bundled unmodified.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Features

- **IceWM** with native taskbar, menu, workspaces and shortcuts.
- **Nitrogen theme** and three palettes/wallpapers.
- Generated **application icons**.
- **Dynamic menu** with categories, favourites and TOOL reverseloop.
- **dmenu** launcher (replaces Wayland-only Fuzzel).
- **feh** wallpaper, optional **dunst** notifications.
- **scrot** screenshots, **slock** screen lock.
- Session menu: logout, suspend, reboot, poweroff.
- Audio with ALSA/PulseAudio and volume keys.
- Bluetooth state, touchscreen via xinput, zram panel.
- Backup/restore, IceWM Doctor, app manager, preferences, sysinfo.
- Trinity/Plasma, LookSwitcher and XPq4 remain optional Q4OS features.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Removed and why

- **Cage and Cage HUD**: no benefit on X11/254 MB; removed with FreeTube-Cage.
- **Noctalia**: no i386 support, too heavy.
- **FreeTube**: no official i386 package.
- **Waybar, Fuzzel, Mako, swaybg, wlogout, grim/slurp, swaylock**:
  replaced by lightweight X11 components.
- **labwc-screen-scaler (Rust)**: removed; use `xrandr` on X11.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Requirements

- **Q4OS basic 32-bit** or Debian i386.
- `icewm` in the repositories; installer checks essential commands.
- 32-bit x86 CPU; **254 MB RAM** testing only.
- Working Xorg.
- Internet for APT.
- Normal user with `sudo`.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## USB boot on Compaq Presario 700 (Plop)

The Presario 700 BIOS cannot boot from USB. Use **Plop Boot Manager**:
it starts from CD/floppy and chainloads the USB stick.

- Official download: https://www.plop.at/en/bootmanager/download.html
- Manual: https://www.plop.at/en/bootmanager/full.html
- Version: **Plop Boot Manager 5.0.15** (`plpbt-5.0.15.zip`).

1. burn `plpbt.iso` to a CD;
2. boot the Presario from the CD;
3. choose **USB**;
4. boot Q4OS 32-bit from the USB stick.

> Plop has **no official GitHub repository**: only plop.at.
> Do not use unverified forks or third-party packages.

<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Install (TEST)

```sh
curl -fsSL https://raw.githubusercontent.com/reverseloop-dev/icewm-q4os-32bit/main/bootstrap.sh | bash
```

Manual:

```sh
git clone https://github.com/reverseloop-dev/icewm-q4os-32bit.git
cd icewm-q4os-32bit
./install.sh --plan
./install.sh
```

Examples:

```sh
./install.sh --theme blue --minimal --browser none --no-freetube --yes
./install.sh --theme red --no-zram --yes
./install.sh --help
```

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Login and session

IceWM is an **X11** session. Installer registers:

`/usr/share/xsessions/icewm-q4os.desktop`

Choose **IceWM** at the Q4OS/TDM login. If missing:

```sh
startx /usr/local/libexec/icewm-q4os/icewm-session
```

Logout: session menu or `Super+Shift+Q`.

## After installation

- `Super+D`: dmenu
- `Super+Enter`: xterm
- `Super+L`: slock
- `Print`: full screenshot
- `Shift+Print`: area screenshot
- `Super+Shift+R`: reload menu/desktop
- `Super+Shift+T`: switch theme
- `Super+Shift+H`: help
- `Super+Shift+Q`: session menu

Backups: `~/.local/share/icewm-q4os/backups/`.
Restore: `./install.sh --restore` or `--list-backups`.
Log: `~/.local/state/icewm-q4os/session.log`.

## Known limitations (TEST)

| Feature | i386 status |
|---|---|
| IceWM + Nitrogen | Needs Q4OS real testing |
| Menu, favourites, app manager | Included |
| Screenshot, lock, session | scrot/slock, needs testing |
| Audio | ALSA/PulseAudio, hardware-dependent |
| Bluetooth | Needs dongle testing |
| Touchscreen | xinput, device-specific |
| Browser | Not recommended at 254 MB; default None |
| Cage/HUD/FreeTube/Noctalia | Removed |
| SDDM/TDM login themes | Not managed; Q4OS TDM stays |

<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# TEST TEST TEST — NOT PRODUCTION

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Credits

Original project: [reverseloop-dev/labwc-q4os](https://github.com/reverseloop-dev/labwc-q4os).
IceWM port: [reverseloop-dev/icewm-q4os-32bit](https://github.com/reverseloop-dev/icewm-q4os-32bit).
Nitrogen theme: jcsl and Marcus Moeller, GPL-2.

Project license: MIT — see [LICENSE](LICENSE).

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛
