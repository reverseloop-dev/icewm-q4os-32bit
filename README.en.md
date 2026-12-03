<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# ⚠️ TEST BUILD — TEST TEST TEST ⚠️

### Experimental project. Do not use as a production desktop.

</div>

# trinity-q4os 32-bit

**Extreme** optimization of a **Trinity/Q4OS 32-bit** session for PCs with
**254 MB RAM**, such as the Compaq Presario 700.

The script **does not install a desktop** and **does not use IceWM**: it only
modifies the existing Trinity session. It installs light browsers, tunes zram
and swappiness, trims TDE processes, and adds XPq4 and LookSwitcher.

🇮🇹 [Italiano](README.md) · 🇬🇧 **English**

## What it does

- **Falkon** and **NetSurf**; optional **Firefox ESR** with:
  - **uBlock Origin**, **Privacy Badger**, **enhanced-h264ify**;
  - **YouTube 360p** extension to save CPU and RAM.
- **Falkon AdBlock** with EasyList, EasyPrivacy and uBlock Origin lists.
- **zram lz4** 50%, priority 100; `vm.swappiness=100`,
  `vm.vfs_cache_pressure=50`.
- **Extreme Trinity**:
  - Twin compositing and effects disabled;
  - desktop icons and session restore disabled;
  - trim of klipper, kaccess, kmix, artsd, kdeconnect, welcome-screen;
  - kicker panel and wallpaper guaranteed by a `starttde` hook;
  - network UI disabled by default (`nmcli`/`nmtui`).
- **XPq4** (Windows XP theme for Trinity) and **LookSwitcher**.
- Default login: **Trinity**.
- Configuration backups in `~/.local/state/trinity-q4os/backups/`.

## Secure installation

One-liner with **SHA256SUMS** and trust-anchor verification, like the
original script:

```sh
curl -fsSL https://raw.githubusercontent.com/reverseloop-dev/icewm-q4os-32bit/main/bootstrap.sh | bash
```

The bootstrap checks the repository, `SHA256SUMS` and the anchor, then runs
`install.sh`. To preview the plan first:

```sh
curl -fsSL https://raw.githubusercontent.com/reverseloop-dev/icewm-q4os-32bit/main/bootstrap.sh | bash -s -- --plan
```

Manual:

```sh
git clone https://github.com/reverseloop-dev/icewm-q4os-32bit.git
cd icewm-q4os-32bit
./install.sh --plan          # plan only, changes nothing
./install.sh --yes           # Falkon + NetSurf + add-ons + XPq4 + LookSwitcher
```

Examples:

```sh
./install.sh --browser both --no-addons --no-xpq4 --no-lookswitcher --yes
./install.sh --browser falkon --keep-network-ui --yes
./install.sh --no-zram --swappiness 60 --yes
```

After installation, **log out and back in**: TDE settings apply at session
start.

## Below 1 GB RAM

With **less than 1 GB RAM** always use this profile; it is designed for
254 MB. Above 1 GB it is safe but conservative.

## Add-on reality check

- **Firefox ESR** supports uBlock Origin, Privacy Badger, enhanced-h264ify.
- **Falkon** does not accept Chrome/AMO extensions: it uses its AdBlock with
  equivalent lists (EasyPrivacy + uBlock filters).
- **NetSurf** has no extension support.

Use Firefox ESR for maximum site compatibility, Falkon or NetSurf for the
lowest memory use.

## Requirements

- Q4OS/Trinity 32-bit or Debian i386 with Trinity installed.
- Normal user with `sudo`.
- `curl` and `git` for the bootstrap one-liner
  (`sudo apt install curl git`).
- Internet access for APT, XPq4 and add-ons.

## Technical plan

- [`docs/PLAN-TRINITY-254MB.md`](docs/PLAN-TRINITY-254MB.md)

## Credits

Original project: [reverseloop-dev/labwc-q4os](https://github.com/reverseloop-dev/labwc-q4os).
XPq4: https://xpq4.sourceforge.io/ · LookSwitcher: Q4OS repository.

Project license: MIT — see [LICENSE](LICENSE).
