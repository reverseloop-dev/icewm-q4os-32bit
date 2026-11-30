<div align="center">
<h3><em>Digital access is a right, not a luxury:<br>
knowing how to adapt and bring an old PC back to life<br>
means turning what seems obsolete<br>
into a concrete opportunity for everyone,<br>
without excluding anyone.</em></h3>
</div>

# labwc-q4os *rebirth*

🇮🇹 [Leggi in italiano](README.md)

**labwc-q4os is the “raise the dead” script:** it brings machines that would
otherwise have been replaced back to a complete, fast and easy-to-manage Debian
system, without changing the hardware.

Every year millions of computers that still work perfectly are thrown away just
because their stock software has become slow, bloated or no longer updated.
**labwc-q4os** turns them into fast, modern and secure workstations, without
changing the hardware.

The idea is **conscious reuse**. You don't need a new machine to browse the web,
write, work or study: you need a well-built system. That's why the project
starts from the solidity of **Debian**, adds the ready-made, proven
configuration of **Q4OS** and uses **labwc on Wayland** as the desktop: a
minimal compositor (the program that draws the windows) that uses few
resources, lowers CPU and RAM load and makes interaction more immediate, even
with just a few gigabytes of memory.

The result is a polished, complete desktop with three matching themes, a modern
login screen and all everyday tools already configured. The Trinity and Plasma
sessions remain available: labwc-q4os **adds** a session, it doesn't force a
replacement.

**This is not yet another “fast distro”.** It is a targeted intervention:
installed on top of an already solid base, it gives you back a complete system
without touching the hardware. The installation is designed for **Q4OS 6** (the
configuration tested today) and for **pure Debian** (support being tested): in
both cases it adds the lightweight desktop, the administration tools and
everything you need to work every day.

**Choose your base, add the lightweight desktop.** Q4OS, Debian or the
Debian-derived distribution you prefer: the script takes care of labwc, the
bar, launcher, themes, login, updates and diagnostics. The goal is a
**perfectly working, fast, intuitive and easy-to-manage Debian system**,
responsive even on machines with **1 GB of RAM**, without giving up graphics,
existing sessions or freedom of choice.

 **Recommended RAM:** choose **Waybar + Fuzzel** if the VM has **1–2 GB**;
 **Noctalia** only if you want to test it with more RAM.

> ### Reuse, stability, performance
>
> Less e-waste, more useful computers. labwc-q4os doesn't require recent hardware or experimental systems: it combines the solidity of Debian and the optimizations of Q4OS with the lightness of labwc, offering a  >
> modern, fast, low-consumption Wayland desktop.
>
> On top of that, to get the most out of battery, RAM and CPU, it includes cage mode (kiosk): launching a single predefined application directly from the shell, removing every unnecessary graphical element. The PC you already own can be fast again.
>
> **[Download Q4OS 6](https://www.q4os.org/downloads1.html)**

[![Q4OS](https://img.shields.io/badge/Q4OS-6.x%20Andromeda-1e293b?style=flat-square)](https://q4os.org)
[![Debian](https://img.shields.io/badge/Debian-13%20Trixie-a80030?style=flat-square)](https://debian.org)
[![Wayland](https://img.shields.io/badge/Wayland-labwc-3b82f6?style=flat-square)](https://labwc.github.io)
[![License](https://img.shields.io/badge/license-MIT-4d9375?style=flat-square)](LICENSE)

> **reverseloop-dev** · https://github.com/reverseloop-dev/labwc-q4os · **v1.28.8**

---

<table>
<tr>
<td width="50%"><img src="preview/btop-labwc.png" alt="btop++ a tutto schermo su labwc con Noctalia"><br><em><b>btop++</b> full screen in <b>labwc</b> with <b>Noctalia</b>, CPU and memory only: <b>≈801 MiB</b> used, CPU 2%. The shell uses more than Waybar.</em></td>
<td width="50%"><img src="preview/btop-cage.png" alt="btop++ a tutto schermo su cage-kiosk"><br><em><b>btop++</b> full screen in <b>cage-kiosk</b>, CPU and memory only: <b>≈649 MiB</b> used, CPU 0%. No shell and no bar.</em></td>
</tr>
<tr>
<td width="50%"><img src="preview/firefox-labwc.png" alt="Firefox su labwc con about:processes"><br><em><b>Firefox</b> in <b>labwc + Noctalia</b>: resource usage read from <code>about:processes</code>.</em></td>
<td width="50%"><img src="preview/firefox-cage.png" alt="Firefox su cage-kiosk con about:processes"><br><em><b>Firefox</b> in <b>cage-kiosk</b>: the same usage from <code>about:processes</code>.</em></td>
</tr>
</table>
<p><em>To keep an eye on the charge even when you're not looking at the bar, the project includes a small <b>battery indicator</b> app that always sits at the bottom: neon outline, fill level and percentage. It follows the theme colors; its position can be set to <b>left, center or right</b>.</em></p>



<table>
<tr>
<td align="center"><img src="preview/battery-red-left.png" alt="Indicatore batteria rosso a sinistra"><br><em>Red, left</em></td>
<td align="center"><img src="preview/battery-blue-center.png" alt="Indicatore batteria blu al centro"><br><em>Blue, center</em></td>
<td align="center"><img src="preview/battery-green-right.png" alt="Indicatore batteria verde a destra"><br><em>Green, right</em></td>
</tr>
</table>

## Trinity or Labwc: your choice

**Q4OS remains the base system.** labwc-q4os doesn't replace Trinity or
Plasma: it adds a **labwc** session you can select at login. You can keep
everything and pick the environment you prefer each time.

- **Trinity** is the classic Q4OS session: taskbar, Start menu and a
  Windows-like layout. It's the right choice if you come from Windows, if you're
  more comfortable with a traditional interface or if you want to stay true to
  the Q4OS desktop. The installer can add **LookSwitcher** (Trinity only) to
  change its themes in one click.
- **Labwc** is this project's Wayland session: a minimal compositor,
  **maximum responsiveness**, few distractions and low CPU, RAM and GPU usage.
  It's designed for those who want a modern, essential desktop, especially on
  old or low-powered PCs.
- **Plasma** remains available for those who prefer the full KDE environment.
  However, it needs much more RAM and disk space: it is **not recommended** on
  older PCs or on machines with little memory (RAM) or little storage.

In short: **Trinity for Windows-like familiarity, Labwc for responsiveness and
an uncluttered environment.**

## What labwc-q4os adds

- **labwc** compositor with rounded decorations, shadows and snapping; windows
  with the three classic buttons.
- **Waybar + Fuzzel** (default) or **Noctalia v5**: bar, launcher,
  notifications, clock, tray and session menu, with either the lightness of
  separate components or the integration of a single shell.
- **Mako** for notifications, **swaybg** for the wallpaper, **swaylock** for
  locking and **labwc-power-menu** for the session.
- Three complete themes that can be switched on the fly, with three 2560×1440
  wallpapers and original SVG icons matching the palette.
- **Consistent look**: all the project's apps (Preferences, ZRAM, Login,
  Updates, Apps in Fuzzel, Apps in the menu) follow the active theme.
- **Three SDDM login screens** with different layouts (Aurora Card, Split
  Studio, Bottom Dock), IT keyboard and the Labwc session preselected. The login
  screen can automatically follow the wallpaper colors.
- **Apps in the Labwc menu** and **Apps in Fuzzel**: add, organize or remove
  applications with icon selection; system entries stay protected.
- **Chromium** or **Firefox ESR**, with the three extensions
  (**uBlock**, **Privacy Badger**, **enhanced-h264ify**); **qpdfview** as a
  lightweight PDF reader; **FreeTube** for YouTube with a GUI; **btop** for
  system monitoring.
- GTK **installation wizard**: theme-colored pages, rounded corners, yes/no
  choices and **Back/Next** all the way to the first page.
- **YouTube 360p bookmark** in Chromium and Firefox ESR; updates for external
  apps (Firefox ESR, Noctalia) through their APT repositories.
- **RIDOTTO AD ICONA** (minimized) under **File manager**: a dynamic menu
  (pipemenu) listing minimized windows; one click restores them, Noctalia
  included.
- **ZRAM**, **Labwc Doctor**, **Preferences**, desktops 1–4 and a built-in
  guide in Italian.
- **Battery indicator** at the bottom (left, center or right) with exact
  percentage, proportional fill and neon outline; position and percentage are
  chosen in **Preferences**.
- **Short menu**: Settings and TOOL reverseloop are grouped into themed
  submenus, so entries don't get cut off. Apps created by the user
  (`.desktop` files in `~/.local/share/applications`) all go inside
  **TOOL reverseloop**, in the same categories as the main menu, and duplicate
  entries (same program, favorites, fixed entries) are removed: each app
  appears only once.
- **Q4OS Software Centre** in the **System** menu in labwc too, and a
  **self-updating** menu (`labwc-menu-watch`): VLC goes straight to Multimedia,
  entries without a category to **Other applications**.
- **Bluetooth** off by default; if you turn it on from *TOOL reverseloop >
  Sistema e diagnostica > Bluetooth* (or with `bluetoothctl`) it stays on after
  a reboot, and if you turn it off it stays off.
- **GRUB** (only if you answer yes to the question, default no): boot menu
  timeout reduced to **1 second**, with a backup of `/etc/default/grub`. The
  question appears both in the terminal installation and in the **GTK wizard**,
  as well as in the GUI **quick update** prompt.
- **Interactive updates**: version check, notification popup that closes after
  15 s and an update in the terminal that asks the questions again; in the
  graphical prompt you can reconfirm the 1-second GRUB timeout.
- zram and swappiness configurable during installation.

**In short:** first you choose whether to change the parameters; then a small
GUI with checkboxes collects the installation choices (browser, shell, zram,
swappiness, **1-second GRUB**, touchscreen, LookSwitcher, qpdfview). The shell
completes the rest with keyboard layout, display manager and theme. Then the
installation starts. Every question has a matching flag (`--keyboard`,
`--zram`, `--touch`, `--lookswitcher`, `--shell`, `--sddm`, `--theme`,
`--browser`, `--qpdfview`, `--grub-1s`); `--quick` and `--configure` force a
quick update or a full configuration.

---

## Previews

| Nordic Cobalt (blue) | Muted Crimson (soft red) | Sage Emerald (sage green) |
|---|---|---|
| ![Nordic Cobalt](preview/nordic-cobalt.png) | ![Muted Crimson](preview/muted-crimson.png) | ![Sage Emerald](preview/sage-emerald.png) |

Each wallpaper carries the discreet `reverseloop-dev` signature in the bottom
right corner.

### The project's apps

| Desktop preferences | Apps in the Labwc menu |
|---|---|
| ![Preferenze](preview/app-preferences.png) | ![App nel menu](preview/app-manager.png) |

| Updates and version history | ZRAM — compressed memory |
|---|---|
| ![Aggiornamenti](preview/app-update.png) | ![ZRAM](preview/app-zram.png) |

All windows use labwc decorations with the three buttons
**minimize, maximize, close** at the top right. Chromium is also launched with
the Wayland options and the required decorations.

---

## Recent fixes

- **Theme preserved**: quick update and shell switching no longer reset the
  theme to Nordic Cobalt; `~/.config/labwc/theme` takes priority over the
  options saved in `/etc/labwc-q4os/install-options`.
- **Bars at the top and no black screen**: default position is **top** for
  Waybar and Noctalia (also written to the `99-labwc-q4os.toml` overlay). When
  switching from Noctalia to Waybar, the wallpaper is started and checked
  **before** stopping Noctalia; Waybar retries if it exits immediately.
- **Power saving**: TLP (`tlp`, `tlp-rdw`) installed and enabled if there is no
  other power manager; it stays active in **Cage** too.
- **Screen scaling**: two identical sliders, one for **windows** and one for
  the **menu**. The menu slider also resizes window titles (font in `rc.xml`
  and padding in `themerc-override`); before, the menu stayed large. Entry in
  **TOOL reverseloop → Schermo e monitor**.
- **Bar position**: in Preferences you choose **Top** or **Bottom** for Waybar
  and Noctalia; the change is immediate and persists after login and updates
  (`~/.config/labwc/bar-position`).
- **Wallpapers**: **reverseloop-dev** logo in the center, semi-transparent and
  tone-on-tone, with the **labwc-q4os rebirth** wordmark above it, aligned to
  the «r», built into the generator and the three final wallpapers.
- **Updates**: the online version is read from the GitHub API, not from the raw
  branch file that stays in the CDN cache; new releases show up immediately.
- **Battery indicator**: **Icon** switch next to **Percentage** to show or hide
  the whole indicator.
- **Vertical scrolling** in all reverseloop apps when the window doesn't fit on
  the screen.
- **README**: screenshots of **btop++** (CPU and memory only) and **Firefox** in
  labwc with Noctalia and in cage-kiosk, with captions.

All changes, release by release: **[CHANGELOG.md](CHANGELOG.md)**.

---

## Modern SDDM login

If the system uses **TDM**, the installer offers to switch to **SDDM** (default
yes; `--keep-tdm` to stay on TDM). With SDDM, **three complete login screens**
are installed, each with a different layout and style:

| Theme | Color | Layout |
|---|---|---|
| **Aurora Card** | blue | central glass card, animated aurora, dot grid |
| **Split Studio** | soft red | side panel with large clock, form on the right, sharp corners |
| **Bottom Dock** | sage green | horizontal bar at the bottom, radial glow, compact form |

All of them have a **user** and **session** selector (Trinity/TDE and Labwc),
password field, clock and date in Italian, Shut down/Restart/Suspend buttons
and the **Tastiera: IT** (Keyboard: IT) label. The **Labwc session is
preselected**.

| Aurora Card (blue) | Split Studio (red) | Bottom Dock (green) |
|---|---|---|
| ![Aurora Card](preview/login-aurora-card.png) | ![Split Studio](preview/login-split-studio.png) | ![Bottom Dock](preview/login-bottom-dock.png) |

**Sync with the wallpaper.** In Preferences there is the switch *Login con gli
stessi colori dello sfondo* (Login with the same colors as the wallpaper): when
it's on, changing the desktop theme (blue/red/green) automatically updates the
login screen too. The switch is in the same panel as the wallpaper selector. To
pick a login screen different from the theme, use the **Schermata di login**
(Login screen) app (right-click menu):

```bash
labwc-login-theme              # grafica: tre anteprime + switch
labwc-login-theme --show       # stato in JSON
labwc-login-theme --apply muted-crimson
```

Applying it to the login screen asks for the root password only once
(`pkexec`); the change takes effect at the next login.

In the center of the background, behind the cards, the **reverseloop-dev
logo** appears **only once, large and centered**, with **2 cm of margin on the
left and right**: monochrome, tinted with the theme color (blue `#3b82f6`,
red `#c0565b`, green `#4d9375`) and very transparent. Above the
**reverseloop-dev** wordmark is **labwc-q4os rebirth**, aligned to the «r».
The PNG is generated in
`/usr/share/labwc-q4os/login-themes/<tema>/logo-pattern.png` with
`scripts/generate-login-logo.py` (Pillow, same luminance mask as the
wallpapers, fixed seed per theme: the result is always identical).

![App Schermata di login](preview/login-theme-gui.png)

The login keyboard is **IT** by default: the installer uses `localectl`,
`/etc/default/keyboard` and a fallback in
`/etc/X11/xorg.conf.d/00-keyboard.conf` for SDDM (X11); labwc uses
`XKB_DEFAULT_LAYOUT=it`. To change the login layout:

```bash
sudo localectl set-keyboard-layout it
# oppure it,us
```

### If the login was Plasma or Breeze

If SDDM was configured by the **Plasma** desktop (Breeze theme or Wayland
greeter), the installer detects it and writes
`/etc/sddm.conf.d/zz-labwc-q4os.conf`: as the last drop-in, it overrides
Plasma's files and forces the `labwc-q4os` theme, `DisplayServer=x11` and the
`labwc.desktop` session.

The Labwc session also uses a small wrapper,
`/usr/local/libexec/labwc-q4os/labwc-session`: it sets `HOME` and the correct
XDG variables, repairs the configuration if something is missing
(`labwc-doctor --fix`) and writes the outcome to
`~/.local/state/labwc-q4os/session.log`. The watchdog starts Waybar or
Noctalia if they are not running, without reloading the desktop at every login:
the automatic reload with a popup has been removed because it was unnecessary.
If needed, **Ricarica menu e desktop** (Reload menu and desktop) is still
available from the menu and with `Super+Shift+R`.

If the login screen still shows Plasma after installation:
```bash
sudo systemctl restart sddm
# controllo dei file:
grep -R "Current=" /etc/sddm.conf /etc/sddm.conf.d 2>/dev/null
cat /usr/share/wayland-sessions/labwc.desktop
```

If you choose to keep TDM, the SDDM theme is still installed but not used: TDM
doesn't support Wayland sessions. In that case start `labwc` from a TTY or
reinstall with `./install.sh --sddm`.

---

## Requirements

- **Q4OS 6.x** (Debian 13 base) or **Debian 13 or later**.
  Q4OS 5.x / Debian 12 do **not** include labwc in their repositories: in that
  case the installer stops with a clear message before changing the system.
- GPU and drivers capable of running a Wayland session (Intel, AMD, NVIDIA
  with up-to-date proprietary drivers).
- A regular user with `sudo` privileges. **Do not run the script as root.**
- Internet connection for the `apt` packages (about 300–500 MB).
- `git` for the one-liner installation.

The existing Q4OS session stays intact: labwc is added as an entry in
`/usr/share/wayland-sessions`. If **TDM** is active — which doesn't support
Wayland — the installer offers to install and enable **SDDM** (default yes),
keeping Trinity/Plasma selectable at login. With `--keep-tdm` the display
manager is left untouched; in that case you can start Labwc from a TTY with
`dbus-run-session labwc`.

### Browser, extensions and qpdfview

The installer lets you choose, with a short description:

1. **Chromium** — Chrome's engine, maximum compatibility with web apps;
   extensions from the Chrome Web Store. Uses more RAM: choose this if web apps
   must work without surprises.
2. **Firefox ESR** (`firefox-esr`) — stable, lightweight Firefox: more privacy,
   extensions from the Mozilla catalog and less RAM than Chromium. Recommended
   on older PCs.
3. **Both** — installs Chromium and Firefox ESR, each with its own extensions.
4. **None** — doesn't install or modify any browser.

The chosen browser **is not reinstalled** if it's already present. If you
choose a browser different from the one already installed, the installer asks
whether to **uninstall the other one** (default: no). With `--yes` or a quick
update nothing is removed.

**Chromium** uses the policy
`/etc/chromium/policies/managed/labwc-q4os-extensions.json` and, on first
launch, installs from the Chrome Web Store:

- **uBlock Origin Lite** (`ddkjiahejlhfcafbddmgiahcphecmpfh`);
- **Privacy Badger** (`pkehgijcmpdhfbdbbnkijodmdjhbjlgp`);
- **enhanced-h264ify** (`omkfmpieigblcllmkgbflkikinpkodlk`).

**Firefox ESR** comes from the Debian repository; the command is `firefox-esr`.
The policy in `/etc/firefox-esr/policies/policies.json` (also copied to
`/usr/share/firefox-esr/distribution/`) adds from the Mozilla catalog:

- **uBlock Origin** (`uBlock0@raymondhill.net`);
- **Privacy Badger** (`jid1-MnnxcxisBPnSXQ@jetpack`);
- **enhanced-h264ify** (`9a41dee2-b924-4161-a971-7fb35c053a4a`).

It also limits web processes to **2** (`dom.ipc.processCount`) and unloads
background tabs when RAM is low (`browser.tabs.unloadOnLowMemory`): less memory
used, at the cost of slightly less isolation between tabs.

Both browsers get the **YouTube 360p** bookmark (`https://youtube.it/`).
In Chromium the local extension sets the quality to 360p; in Firefox ESR the
same extension is installed as an XPI in the `distribution` folder.

**enhanced-h264ify** is the video add-on. By default it blocks **AV1**, **VP9**
and **VP8** on YouTube: the site then serves the **H.264** stream (`avc1`),
which almost every GPU from the last 15 years decodes in hardware. **60fps**
stays enabled. If the PC still struggles, open the extension icon and tick
**Block 60fps**. To check: right-click the YouTube player → **Stats for
nerds** → **Codecs** must show `avc1`, not `av01` or `vp09`. If the browser is
open during installation, close and reopen it to apply the policy.

Flags: `--browser chromium|firefox|none`; `--chromium`, `--firefox`,
`--no-chromium` and `--no-browser` remain valid. With `--skip-apt` the browser
can't be installed, but the extensions are configured if it's already present.

For YouTube, **FreeTube** was chosen: a client with a graphical interface,
installed from the official `.deb` package. It is the only YouTube app
included: no SMTube or outdated WebKit players.

### Volume keys and AVVIA CAGE

The **volume up/down/mute** keys are intercepted by `keyd` and work inside Cage
too.

**What Cage is and why I use it.** labwc is the normal desktop: bar, menu,
windows, wallpaper. **Cage**, on the other hand, is a minimal compositor that
shows **a single application full screen**, with no bar, no menu and no
desktop. When an app is launched in Cage, labwc is **actually closed** (it's
not a full-screen window inside labwc): only Cage and the app stay in memory.
I chose Cage for old PCs and Chromebooks with little RAM: a video or a browser
takes up almost all available memory, so Cage gets everything else out of the
way. When the app closes, labwc restarts by itself. Since labwc is closed,
**save your documents first**: unsaved changes are lost.

In the **TOOL reverseloop** menu, the **AVVIA CAGE** (Start Cage) entry closes
labwc and opens a console inside Cage: from there you can launch directly:
```
chromium
firefox-esr
labwc-freetube-cage    # FreeTube with X button or Ctrl+Shift+Q
```
With the **(cage)** shortcuts labwc is closed, the app starts in Cage and, when
it closes, labwc restarts automatically. After a script update you need **one
logout/login** to load the new session wrapper; until then Cage uses the nested
fallback. The **FreeTube (cage)** entry asks for confirmation before closing
labwc. If instead you launch `cage` manually from a console, you stay in the
shell: use `labwc-return` or `Ctrl+Alt+F1`.

In the **AVVIA CAGE** console, typing `exit` closes Cage **for good** along
with any remaining apps, exactly like FreeTube's X: the session wrapper
terminates the process tree and labwc restarts. `labwc-return` is no longer
needed for this case. Save any open documents before exiting.

**Battery in Cage (Ctrl+Alt+B).** Apps launched in Cage — from the menu, from
the *(cage)* shortcuts or by hand with `labwc-cage` — go through
`labwc-cage-app`. Cage has no layer-shell and only one client, so the HUD is
drawn **inside the app** (`labwc-cage-hud`): Chromium, Chrome, Brave, Edge,
Vivaldi, Opera and FreeTube use the **local DevTools** on `127.0.0.1`;
**Firefox** uses its **WebDriver BiDi** (`--remote-debugging-port`).
The box is **visible at startup** in the bottom left, with battery, percentage
and the key combination next to it: `clicca o Ctrl+Alt+B per nascondere`
(click or Ctrl+Alt+B to hide) (green, amber below 35%, red below 15%; "in
carica" (charging) when plugged in; "AC" without a battery). A **click on the
box** slides it to the left with an animation, leaving a thin **tab** visible;
a click on the tab opens it again. From the keyboard **Ctrl+Alt+B** (and
`Ctrl+.` as an alias); where Alt+letter opens menus (Firefox) use
**Ctrl+Shift+.** (Ctrl+>).

**Battery add-on (Firefox and Chromium).** The installer also adds an add-on
(`addons/battery-hud`) that draws the same HUD **inside every page**,
independently of DevTools: it shows the percentage, charging state and
**estimated time** (`≈ 3h 20m`, or `≈ 1h 10m al pieno` (to full) while
charging), computed by the native host `battery-native-host` by reading
`/sys/class/power_supply`.
- Firefox: distribution XPI in `/usr/lib/firefox-esr/browser/extensions`,
  with a system pref that allows the unsigned add-on (ESR).
- Chromium/Chrome: extension in `/usr/share/labwc-q4os/battery-hud/chromium`,
  loaded by `labwc-cage-app` with `--load-extension`.
- Native messaging declared in `/usr/lib/mozilla/native-messaging-hosts` and
  `/etc/chromium|/etc/opt/chrome/native-messaging-hosts`.
If the add-on is active, the HUD injected by `labwc-cage-hud` is not duplicated
(`data-lbqc-ext` marker). Same click/tab/Ctrl+Alt+B. The HUD also appears on
the **new tab** page (the add-on's internal page) and the "closed" state is
remembered: if you hide it, it stays hidden when you open other pages and tabs.

**Mouse in Cage.** Cage on DRM (direct access to the graphics card) reads the
mouse and keyboard directly: it needs the `libinput` backend next to `drm`
(`WLR_BACKENDS=drm,libinput`) and the user in the `input` group. The installer
adds the group when it installs Cage and uses the software cursor. One
logout/login is needed after the update; without either requirement, apps in
Cage don't receive the pointer, even if Cage starts.

**Touchpad.** A two-finger tap sends a **right click**. The physical click uses
touchpad areas: **bottom left = left**, **bottom right = right**
(`tapButtonMap lrm`, `clickMethod buttonAreas`); this also applies to the
“Elan Touchpad” of Chromebooks. It is configured in `rc.xml` and applied with
`labwc --reconfigure` or at login.

**Touchscreen.** One finger is the native left click. **Two fingers = right
click**, **three fingers = Esc**: useful to exit FreeTube or browser full
screen, both in labwc and in Cage, without a keyboard. It works through
`labwc-touch-tap` and `/dev/uinput` (a virtual device; the installer grants
access to the `input` group).

**Back to labwc after Cage.** If you launch `cage` manually from the console,
the wrapper shows instructions before and after the app. Don't launch `labwc`
from the console: the compositor is still active and DRM is busy. Use:
```bash
labwc-return
```
In the **AVVIA CAGE** console, `exit` is enough: Cage and any remaining apps
are closed and labwc restarts by itself, just like with FreeTube's X.

Alternatively, `Ctrl+Alt+F1` takes you back to labwc's VT. `labwc-return`
detects the VT of the active session and returns to it; if labwc is no longer
running, it restarts SDDM.

**Why it doesn't ask for the password when you come back.** Cage closes
**labwc**, not the login session. SDDM stays out of it and the wrapper restarts
labwc in the same session: there was no logout, so there's no login to redo.
Only the user session services stay active (systemd, PipeWire, portals,
keyring), which the apps in Cage need; labwc, Noctalia, Waybar, Mako, swaybg,
Xwayland and the update check are terminated. To get the login screen you need
a real logout from the session.

### FreeTube and Cage

FreeTube is installed from the **dedicated APT repository** (GHaaAPT) or from
the official GitHub package: about **100 MB**, no Flatpak/Flathub. If FreeTube
is already installed it **is not reinstalled**: the installer compares the
version on the PC with the one in the repo and updates only if the PC's version
is older (no downgrade). To avoid the **SABR** loop (an issue in YouTube's
streaming system, which shows “reloading player according to SABR request”),
the installer uses **FreeTube 0.23.15**, the last version without SABR: it
verifies the SHA-256 and locks it with `apt-mark hold`, so `apt upgrade`
doesn't replace it, and the built-in update check is disabled. To try the
latest version: `FREETUBE_PIN=latest ./install.sh` (it may have the SABR bug).
The installer asks whether to install it and creates **two** shortcuts, as for
the browsers: **FreeTube** opens FreeTube in labwc with the normal window X;
**FreeTube (cage)** asks for confirmation (warning that labwc will be closed
and unsaved files will be lost), starts FreeTube full screen in Cage and shows
an **X in the top right** to close it; when it closes, labwc restarts
automatically. The X always stays on top, even during full-screen playback,
above menus and dialogs. Alternatively **Ctrl+Shift+Q** and **Alt+F4** work.
Closing doesn't depend on the FreeTube window: if the app ends up in the tray
or hangs on close, the wrapper terminates the process anyway (first `SIGTERM`,
then `SIGKILL`) and labwc restarts. If even the page were completely frozen,
use `Ctrl+Alt+F2` and, from the console, `pkill -TERM -f freetube` (or
reboot). The default video quality is **360p** in both modes.

For Chromium and Firefox ESR two shortcuts are created: a normal one and one
with the **(cage)** suffix, which uses the same full-screen mechanism. If you
choose both browsers, the installer installs and configures both.

Flags: `--freetube` / `--no-freetube`; `--both-browsers` for Chromium and
Firefox ESR together.

Firefox ESR comes from the Debian repository and updates with
`apt update && apt upgrade`; Noctalia uses the project's APT repository.
After an update, the browser and shell are updated too.

**qpdfview** is offered as a lightweight PDF reader, suited to old PCs: the
installer asks whether to install it, doesn't reinstall it if it's already
there and doesn't touch file associations. Flags: `--qpdfview` /
`--no-qpdfview`; with `--skip-apt` the question installs nothing.

### Touchscreen

During installation the script asks whether the PC has a touchscreen; the
default is **yes** when `labwc-touchscreen` finds a device with
`INPUT_PROP_DIRECT`. `--touch` / `--no-touch` skip the question.

With the touchscreen enabled, the installer:

- installs `wvkbd`, `lisgd`, `libinput-tools`, `wlr-randr`;
- adds the user to the `input` group (a new login is needed for gestures);
- writes `~/.config/labwc/touchscreen.enabled`;
- sets in `environment`: `QT_SCALE_FACTOR=1.25`, `GDK_SCALE=1`,
  `MOZ_USE_XINPUT2=1`;
- raises the `rc.xml` font to 13 and the title buttons in the theme to 44 px;
- at startup launches `wvkbd-mobintl --hidden` and `lisgd`: **swiping up from
  the bottom edge** shows/hides the keyboard with `SIGRTMIN`.

If `wvkbd` or `lisgd` are not available in the repositories, the installer
warns you and the rest of the session stays unchanged.

### Bar and launcher: Waybar + Fuzzel or Noctalia v5

After the touchscreen question, the installer asks how to handle the bar,
launcher and notifications. The choice can be forced with
`--shell waybar|noctalia` and can be changed later by rerunning the installer
with the same flag.

| | **Waybar + Fuzzel** (default) | **Noctalia v5** |
|---|---|---|
| **What it is** | Separate components: Waybar, Fuzzel, Mako, swaybg | A single shell: bar, launcher, notifications, control center, wallpaper, lock |
| **Resources** | Very light on CPU, RAM and GPU; suited to old PCs and VMs | Native OpenGL ES, very polished but more demanding on RAM and GPU |
| **Look** | GTK3, labwc-q4os theme colors | Its own panels and animations, palette generated from the wallpaper |
| **Usage** | Each piece is independent; Fuzzel and Zenity are also used by the project's tools | Integrated, modern experience with unified graphical settings |
| **Installation** | Standard Debian packages | Third-party APT repository `pkg.noctalia.dev`, Debian/Q4OS amd64/arm64 only |
| **Configuration** | Ready-made project files (`configs/`) | `~/.config/noctalia/config.toml`, hot-reload |

In Noctalia mode the installer adds the official Noctalia project repository,
installs the `noctalia` package, binds the launcher keys (`Super+D`,
`Super+Spazio`, `Alt+F2`) to Noctalia and uses
`[theme] source = "wallpaper"` so the palette follows the active theme's
wallpaper. It also sets the **project's wallpaper folder**
(`~/.local/share/labwc-q4os/wallpapers`) as the Noctalia picker directory, so
the three wallpapers show up in the gallery; at login it applies the current
theme's wallpaper. **Waybar, Mako and Fuzzel are removed** (with Fuzzel
missing, the project's tools use Zenity as a selector); `swaybg` remains only
as an immediate wallpaper until Noctalia is ready, then it's stopped. If the
Noctalia installation fails (network, architecture, unreachable repository),
Waybar + Mako + swaybg are reinstalled and enabled, without interrupting the
rest.

To speed up login on VMs and slow networks, the installer also writes
`~/.config/noctalia/99-labwc-q4os.toml` with `offline_mode = true`: no
community templates/palettes, weather or exchange rates at startup; the
wallpaper folder remains the project's one. On machines **without a Bluetooth
adapter** the `bluetooth` service is masked: BlueZ can't start, and without
this Noctalia would wait 25 seconds for D-Bus at every login. With an adapter
the service stays normal.

With an adapter, Bluetooth starts **off**: the installer applies an `rfkill`
soft-block only if no saved choice exists yet. The choice lives in
`/var/lib/labwc-q4os/bluetooth` and is reapplied at three moments: by the udev
rule when the adapter appears, by the boot service
`labwc-q4os-bluetooth.service` (after `systemd-rfkill` and
`bluetooth.service`, so neither of them can turn it back on) and by
`labwc-bluetooth` when you change your choice. This also works if the adapter
is enumerated late at boot. If you turn it on (menu *TOOL reverseloop >
Bluetooth*, `labwc-bluetooth on` or `bluetoothctl`) it stays on after a
reboot, and if you turn it off it stays off.

The reverse also applies: choosing **Waybar + Fuzzel** removes the `noctalia`
package. The configurations stay, so you can change your mind by rerunning the
installer with `--shell`. The session starts **only one shell**: at login any
previous shell is stopped. A watchdog in the session wrapper checks after a few
seconds that the chosen bar is running; if autostart didn't run, it launches
`labwc-session-start` once. This way the wallpaper and bar appear on their
own, without having to reopen the wallpaper selector.

> Noctalia is an independent project: the APT repository is third-party.
> If you prefer to reduce external dependencies, stay on the default
> Waybar + Fuzzel.

### LookSwitcher for Trinity (Trinity only)

For the classic **Windows** look on Q4OS Trinity there is **XPq4**, a separate
third-party project: <https://xpq4.sourceforge.io/>.

If **Trinity** (the classic Q4OS session) is present on the system, after the
shell choice the installer asks whether to install **LookSwitcher**, the theme
selector of the Q4OS Trinity desktop
([Q4OS site](https://www.q4os.org/) ·
[q4os-trinity/q4os-desktop](https://github.com/q4os-trinity/q4os-desktop)),
with a short description. **It only concerns Trinity and doesn't modify
labwc**, which keeps using its three blue/red/green themes.

- package looked up: `lookswitcher-trinity`, fallback `lookswitcher`;
- if the Q4OS repositories don't provide it, no changes and a warning;
- `--lookswitcher` / `--no-lookswitcher` to skip the question;
- the question is skipped if Trinity isn't installed or with `--skip-apt`.

The installer can also download **XPq4**, the separate project that brings the
Windows look to Q4OS Trinity
([official site](https://xpq4.sourceforge.io/) ·
[SourceForge code](https://sourceforge.net/p/xpq4/code/) ·
[GitHub mirror](https://github.com/pm427276/xpq4)). The file
`setup_xpq4-trinity_5.6-a1.qsi` is saved on the **user's Desktop**, in the
**`INSTALLER XPQ4`** folder.

**XPq4 cannot be installed from labwc**: to complete it you must

1. log out and choose the **Trinity** session at login;
2. open the Desktop and the **`INSTALLER XPQ4`** folder;
3. run `setup_xpq4-trinity_5.6-a1.qsi` and follow the graphical installer.

Flags: `--xpq4` / `--no-xpq4`.

---

## Installation

### One-liner

```bash
curl -fsSL --proto '=https' --proto-redir '=https' --tlsv1.2 https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh | bash
```

With options:

```bash
curl -fsSL --proto '=https' --proto-redir '=https' --tlsv1.2 https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh \
  | bash -s -- --theme blue --yes
```

### Manual

```bash
git clone https://github.com/reverseloop-dev/labwc-q4os.git
cd labwc-q4os
./install.sh
```

### Options

<details>
<summary>Show technical details</summary>


| Option | Effect |
|---|---|
| `--theme blue\|red\|green` | Initial theme: `nordic-cobalt`, `muted-crimson`, `sage-emerald` |
| `--theme nordic-cobalt` | Full theme name |
| `--yes` | No questions: zram and swappiness enabled, current theme or blue |
| `--zram` / `--no-zram` | Enable/disable zram without a prompt |
| `--keyboard LAYOUT` | labwc/login layout: `it`, `us`, `it,us` (default detected) |
| `--touch` / `--no-touch` | Install or exclude on-screen keyboard and touch gestures |
| `--shell waybar\|noctalia` | Bar/launcher: Waybar+Fuzzel (default) or Noctalia v5 |
| `--lookswitcher` / `--no-lookswitcher` | LookSwitcher theme selector for Trinity (Trinity only) |
| `--xpq4` / `--no-xpq4` | Download XPq4 to the Desktop (INSTALLER XPQ4 folder, for Trinity) |
| `--browser chromium\|firefox\|both\|none` | Choose one or both browsers and the extensions |
| `--chromium` / `--firefox` | Shortcuts for `--browser chromium` / `firefox` |
| `--no-chromium` / `--no-browser` | No browser (compatibility) |
| `--qpdfview` / `--no-qpdfview` | Install or exclude qpdfview, lightweight PDF reader |
| `--freetube` / `--no-freetube` | Install or exclude FreeTube 0.23.15 (without SABR) |
| `--both-browsers` | Install both Chromium and Firefox ESR |
| `--quick` | Update right away with the saved options, no questions |
| `--configure` | Ask for all parameters anyway before updating |
| `--swappiness N` | Set `vm.swappiness` to `N` (0–200) |
| `--no-swappiness` | Don't modify `vm.swappiness` |
| `--restore` | Restore the latest backup and exit without installing |
| `--no-restore` | Skip the restore question |
| `--sddm` | Install and enable SDDM if TDM doesn't support Wayland |
| `--keep-tdm` | Don't touch the display manager |
| `--skip-apt` | Skip package installation (configuration only) |
| `--force-os` | Proceed even on non-Debian distributions |
| `--help` | Help |

**All questions come at the beginning**, before `sudo` and before any change.
In normal installations, if a display is available, the installation choices
(browser, shell, zram, swappiness, touchscreen, LookSwitcher, qpdfview,
qpdfview) are made in a **GTK wizard**: colored pages, checkboxes and
Back/Next buttons; the shell completes the remaining questions. With `--yes`,
`--quick` or any explicit flag the GUI isn't opened. To skip it in graphical
mode too: `LABWC_Q4OS_NO_GUI=1`. After the summary, the installation starts
with the choices made; with `--yes` nothing is asked and the defaults are used.

The **first question** is about **restoring**: *“Ripristinare la
configurazione dall'ultimo backup?”* (Restore the configuration from the latest
backup?) (default **No**). If you answer yes, the script puts the files back
as they were before the last update and exits; `--restore` does it without
asking, `--no-restore` skips it. Right after that, if there is a previous
installation, comes the question *“Vuoi modificare i parametri prima di
aggiornare?”* (Do you want to change the parameters before updating?):
- **Yes** → you are asked the options below;
- **No** → quick update with the options saved in
  `/etc/labwc-q4os/install-options`: no questions, only the `sudo` password.

1. **keyboard layout** — detected from the system (`it`, `us`, `it,us`),
   skipped with `--keyboard` or `--yes`.
2. **zram** — compressed RAM with `zstd`, 50% of RAM. Improves responsiveness
   especially on machines with 2–8 GB.
3. **swappiness** — `vm.swappiness` and `vm.vfs_cache_pressure` parameters
   made persistent in `/etc/sysctl.d/99-labwc-performance.conf`.
4. **touchscreen** — if the PC has a touch panel, installs an on-screen
   keyboard and gestures (default yes if one is detected).
5. **LookSwitcher** — only if Trinity is installed: theme selector for the
   Trinity session; doesn't touch labwc.
6. **desktop shell** — Waybar + Fuzzel (default, lightweight) or Noctalia v5
   (integrated shell, more resources; third-party APT repository).
7. **display manager** — only if TDM is active: offers SDDM to make Labwc
   selectable at login (TDM stays installed).
8. **initial theme** — blue Nordic Cobalt, red Muted Crimson or green Sage
   Emerald.
9. **browser** — Chromium, Firefox ESR, both or none, with a line explaining
   what each one is for. The chosen browser isn't reinstalled; if the other one
   is already installed, it asks whether to uninstall it (default no). The three
   extensions are configured automatically.
10. **qpdfview** — only if it isn't already installed: asks whether to add the
    lightweight PDF reader. It doesn't change file associations and doesn't
    reinstall anything.

A transparent technical choice: with zram, swapping happens in compressed RAM,
so `vm.swappiness=100` is desirable and doesn't wear the disk. Without zram the
value drops to `10` to avoid premature swapping to disk. In both cases
`vm.vfs_cache_pressure=50` keeps inodes and dentries in cache, reducing disk
work. With zram, `vm.page-cluster=0` is also set, which is optimal for
in-RAM compression.

zram is configured even if you choose not to enable it: you can turn it on and
off at any time from the graphical panel **ZRAM — memoria compressa** in the
right-click menu, with real-time indicators for usage, compression, swap and
RAM.

At the end, if SDDM was enabled, reboot the system and choose **Labwc** at the
login screen. With TDM: **Menu → Session Type → Labwc** (if available).

The `labwc-*` commands are installed in `~/.local/bin`, which Debian/Q4OS adds
to the `PATH` at login. If your profile doesn't do that:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

---

</details>

## After installation

At the first login the following start automatically:

- with **Waybar + Fuzzel** (default): theme wallpaper (`swaybg`), Waybar,
  Mako for notifications;
- with **Noctalia v5**: the Noctalia shell, which handles bar, launcher,
  notifications, control center and wallpaper (Waybar/Mako/swaybg don't start);
- in both cases: `nm-applet`, `lxpolkit` and clipboard history with `cliphist`
  (if installed).

### Keyboard shortcuts

`Super` is the Windows/Logo key.

| Combination | Action |
|---|---|
| `Super + Invio` | Terminator terminal |
| `Super + D` | Launcher: Noctalia (if chosen) or Fuzzel |
| `Super + Spazio` / `Alt + F2` | Fuzzel launcher |
| `Super + E` | File manager (pcmanfm) |
| `Super + Q` / `Alt + F4` | Close window |
| `Super + A` | Maximize / restore |
| `Super + F` | Full screen |
| `Super + Frecce` | Snap left/right/top/bottom |
| `Super + Tab` / `Alt + Tab` | Next window |
| `Super + 1…4` | Go to desktop |
| `Super + Shift + 1…4` | Move window to desktop |
| `Super + Shift + R` | Reload menu, theme and Waybar |
| `Super + Shift + T` | Change theme |
| `Super + Shift + M` | Menu app editor |
| `Super + Shift + H` | Full guide |
| `Stampa` / `Super + Shift + S` | Area screenshot (grim + slurp) |
| `Super + Stampa` | Full-screen screenshot |
| `Super + L` | Lock screen |
| `Super + Ctrl + L` | Session menu |
| Volume/brightness keys | Audio and brightnessctl |

Right-click on the desktop: full menu. **Double left-click on the desktop:**
guide, shortcuts and system information (versions, theme, repo, last update).
Right-click on the title bar: window menu. Mouse wheel on the desktop: switch
desktop.

---

## Themes

| Theme | Palette | Character |
|---|---|---|
| **Nordic Cobalt** | `#1e293b` · `#3b82f6` | Deep blue, restful, tech |
| **Muted Crimson** | `#261c1e` · `#c0565b` | Muted red, warm, sophisticated |
| **Sage Emerald** | `#1b2624` · `#4d9375` | Sage green, balanced, natural |

Changing the theme updates in real time:

- labwc's `themerc-override` (borders, titles, menu, OSD, snap overlay);
- `~/.config/waybar/style.css`;
- `~/.config/fuzzel/fuzzel.ini`;
- `~/.config/mako/config`;
- `~/.config/wlogout/style.css`;
- the desktop wallpaper.

The chosen theme is kept in `~/.config/labwc/theme` and **is not reset to
Nordic Cobalt** by quick updates or by switching shell: that file takes
priority over the options saved by the installer. With Noctalia the palette
follows the theme's wallpaper.

Commands:

```bash
labwc-theme-switcher                 # selettore Fuzzel/Zenity
labwc-theme-switcher nordic-cobalt   # cambio diretto
labwc-theme-switcher muted-crimson
labwc-theme-switcher sage-emerald
```

The 2560×1440 wallpapers are **pre-generated and included in the repository**
(`configs/wallpapers/`): the installation **copies** them in a few moments,
without regenerating them every time. They were created once with
`scripts/generate-wallpapers.py` (Pillow: mesh gradients, thin geometry, grain
and vignetting). No external links, no third-party licenses.

Manual regeneration, if you want to create them from scratch:

```bash
labwc-generate-wallpapers
```

The images end up in `~/.local/share/labwc-q4os/wallpapers/`.

### Logo in the center of the wallpapers

The three wallpapers include the **reverseloop-dev** logo in the center,
semi-transparent and **tone-on-tone** with the wallpaper color. The logo is in
the generator (`scripts/generate-wallpapers.py`) and is re-tinted for each
theme; the files are in `configs/wallpapers/`.

| Nordic Cobalt | Muted Crimson | Sage Emerald |
|---|---|---|
| ![Logo centro Nordic Cobalt](preview/logo/nordic-cobalt.png) | ![Logo centro Muted Crimson](preview/logo/muted-crimson.png) | ![Logo centro Sage Emerald](preview/logo/sage-emerald.png) |

### Icons matching the theme

Each theme has a set of **original** SVG icons, modern and stylized, drawn
locally and colored with the active palette: blue for Nordic Cobalt, muted red
for Muted Crimson, sage green for Sage Emerald. They aren't downloaded from
external repositories, so there are no licensing doubts or links that could
break.

The set covers terminal, file manager, browser, settings, audio, network,
battery, session, screenshot, monitor, theme, search, folders, documents,
categories, **Home folder, Desktop, Trash**, disks, actions (back, forward,
refresh, copy, paste, delete) and common file types. It is applied to:

- GTK icons: **GSettings** `org.gnome.desktop.interface icon-theme=labwc-q4os`
  (with `gtk-icon-theme-name` in `settings.ini` as a fallback). On Wayland
  `settings.ini` alone is not enough: without GSettings PCManFM stays on
  Adwaita;
- Waybar taskbar;
- Fuzzel;
- Mako;
- ZRAM and Apps in the Labwc menu windows.

When the theme changes, the symlink `~/.local/share/icons/labwc-q4os` points to
the new theme's set; Waybar is restarted. If PCManFM was already open, close
and reopen it to see the new icons right away.

![Icone dei tre temi](preview/icons.png)

---

## Right-click menu

![TOOL reverseloop menu, full list](preview/menu-tool.png)

| App and menu | Change theme | Desktop 1–4 |
|---|---|---|
| ![App and menu](preview/menu-app.png) | ![Change theme](preview/menu-theme.png) | ![Desktop 1–4](preview/menu-desktop.png) |

| Screen and monitor | Session | System and diagnostics |
|---|---|---|
| ![Screen and monitor](preview/menu-screen.png) | ![Session](preview/menu-session.png) | ![System and diagnostics](preview/menu-system.png) |

The menu is generated dynamically by `scripts/render-menu.py` by reading the
installed `.desktop` files:

1. **★ Favorite apps** — chosen by the user, at the top of the menu.
2. **Categories** — Internet, Multimedia, Graphics, Office, Development, Games,
   Education, Science, System, Settings, Accessories, Other applications.
   The **Settings** submenu groups apps into **Appearance and desktop**,
   **Display and hardware**, **System and session** and **Other settings**.
3. **TOOL reverseloop** — a few top-level entries (AVVIA CAGE, Desktop
   preferences, Help) and the submenus **App e menu**, **Cambia tema**,
   **Desktop 1–4**, **Schermo e monitor**, **Sessione**, **Sistema e
   diagnostica** (Apps and menu, Change theme, Desktop 1–4, Display and
   monitor, Session, System and diagnostics). This keeps the menu short and the
   last entries don't get cut off.

The menu updates **by itself**: `labwc-menu-watch` watches the `.desktop`
directories and, when you install or remove an app, regenerates `menu.xml` and
reloads labwc. For example VLC immediately appears in **Multimedia**; an app
without a known category ends up in **Other applications**.

**System** also contains **Q4OS Software Centre** (the original graphical
software center of Q4OS/Trinity, `/usr/bin/swcentre.exu`) when installed: its
`.desktop` entry is reserved for TDE, but labwc adds it anyway so you can
install applications graphically.

### Apps in the menu, favorites and categories

Fuzzel **doesn't support per-entry context menus**: right-clicking an app
inside Fuzzel can't be intercepted. To get the same function there is **App
nel menu Labwc** (Apps in the Labwc menu, `labwc-app-manager`), which you can
open from:

- right-click on the Waybar launcher icon;
- desktop menu → **TOOL reverseloop → Gestisci app e preferite** (Manage apps
  and favorites);
- Fuzzel search: “App nel menu Labwc”.

Here, **right-clicking a row** lets you:

- **Open** the app;
- **Add to favorites**;
- **Move to a category** (Multimedia, Internet, Graphics, Office, ...);
- **Remove from favorites**;
- **Restore the automatic category**.

Favorites are removed **only from this app**: the “Rimuovi dai preferiti...”
(Remove from favorites...) submenu has been removed from the desktop menu. At
the bottom of the app there's a reminder: *right-click an app for options*.

### Desktop preferences and desktops

Right-click → **TOOL reverseloop → Preferenze della scrivania Labwc** (Labwc
desktop preferences) opens a single panel to:

- choose the theme and therefore icons, Waybar, Fuzzel, wallpaper;
- set the keyboard to `it`, `us` or `it,us`;
- select desktops **1–4**;
- choose the **battery indicator position** (left, center, right), whether to
  show the percentage and whether to show the icon;
- choose whether the **Waybar or Noctalia** bar sits at the **top or bottom**;
- open ZRAM, updates, Apps in the menu and help.

Waybar also shows the **`[1] 2 3 4`** indicator: click the indicator to choose
the desktop. Desktops can also be selected with `Super + 1…4` and with the
mouse wheel on the desktop.

### Screen scaling

**TOOL reverseloop → Schermo e monitor → Scala dimensioni dello schermo**
(Display and monitor → Scale screen size) (command `labwc-screen-scaler`)
opens the **Rust** port of Q4OS's *Screen scaling*, rewritten for
Wayland/labwc. The logic is the original one: it detects the primary monitor's
DPI from `wlr-randr`, **two identical sliders** from **0 to 20** with
**10 = 1.0×** in the middle: the first for **windows**, the second for the
**menu**. Advanced options with a cm ruler and preview, **Defaults / Apply /
Cancel** buttons. Below 10 things get smaller, above 10 they get bigger. The
menu and window titles are rewritten in `~/.config/labwc/rc.xml` and
`~/.config/labwc/themerc-override`, so the change also applies to the
right-click menu.

- **Apply** saves the scale in `~/.config/labwc/screen-scale.conf` and updates
  the managed block inside `~/.config/labwc/environment` (`Xft.dpi`,
  `GDK_SCALE`, `GDK_DPI_SCALE`, `QT_SCALE_FACTOR`, `XCURSOR_SIZE`). Changes take
  effect at the next login, as in the original TDE tool.
- **Defaults** asks for confirmation and resets everything to system values.
- From the terminal: `labwc-screen-scaler --status`, `--probe`, `--apply 8`
  (value 8 = 0.8×), `--reset`, `--self-test`.

The tool is compiled by the installer with `rustc` (no dependencies other than
GTK3, already present): the source is `tools/labwc-screen-scaler.rs`.

Windows use labwc server-side decorations with the three classic buttons
**minimize, maximize, close**; `GTK_CSD=0` prevents GTK apps from replacing the
title bar with client-side decorations.

![App nel menu Labwc](preview/app-manager.png)

![Menu contestuale tasto destro](preview/app-manager-context.png)

### Adding or removing apps

Right-click → **TOOL reverseloop** → **Gestisci app e preferite** (Manage apps
and favorites) (or `Super + Shift + M` for the quick Fuzzel editor).

The editor uses Fuzzel (`--dmenu`) on Wayland, with fallback to Zenity and
Whiptail. It reads:

- `/usr/share/applications`
- `/usr/local/share/applications`
- `~/.local/share/applications`
- Flatpak exports
- Snap desktop entries

On every change:

1. `~/.config/labwc/favorites.tsv` is updated;
2. `menu.xml` is regenerated;
3. `labwc --reconfigure` applies the menu immediately.

`favorites.tsv` survives updates and reinstallations.
The menu is already updated: there's no need to restart the session.

### Manual reload

The **Ricarica menu e desktop** (Reload menu and desktop) entry or
`Super + Shift + R`:

- `labwc --reconfigure`;
- Waybar restart;
- `makoctl reload`.

---

## Built-in help

`Super + Shift + H`, a double left-click on the desktop, or right-click →
**Aiuto, scorciatoie e sistema** (Help, shortcuts and system), opens an
Italian guide with:

- all keyboard shortcuts;
- how to use Fuzzel and `--dmenu` mode;
- path and purpose of every configuration file;
- examples for editing `rc.xml`, `style.css`, `fuzzel.ini`, `mako/config`,
  `autostart` and `environment`;
- reload and troubleshooting commands;
- screenshot handling and clipboard history;
- script version, installation date, app versions, theme, session and link to
  the repository.

The source file is `~/.config/labwc/help.txt`.

---

## Italian keyboard and login layout

During installation the system and language layout is detected. With an
Italian locale the default is **`it`**; you can also choose `us` or `it,us`
(Alt+Shift to switch between them).

```bash
./install.sh --keyboard it
./install.sh --keyboard it,us
```

The following are configured:

- `~/.config/labwc/environment` → `XKB_DEFAULT_LAYOUT=it` (and switch options);
- `/etc/default/keyboard` and `localectl` → login/console layout (TDM, SDDM, TTY).

To change labwc only:

```text
~/.config/labwc/environment
  XKB_DEFAULT_LAYOUT=it
  # XKB_DEFAULT_OPTIONS=grp:alt_shift_toggle   # solo per it,us
```

Then `Super+Shift+R` or `labwc --reconfigure`. For the login:

```bash
sudo localectl set-keyboard-layout it
# oppure
sudo dpkg-reconfigure keyboard-configuration
```

---

## Power saving (TLP)

The installer installs and enables **TLP** (`tlp`, `tlp-rdw`) on laptops, if
another power manager (`power-profiles-daemon`, `auto-cpufreq`) isn't already
present. TLP is a **system-level systemd** service: it stays active in
**Cage** too, where labwc is closed, and isn't stopped by session changes.

Quick check:

```bash
systemctl is-active tlp
sudo tlp-stat -s     # stato, modalità battery/AC
sudo tlp-stat -b     # batteria e soglie di ricarica
sudo tlp-stat -p     # CPU, governor, EPP
```

If another power manager is installed, TLP is left alone: two managers together
would override each other.

## ZRAM — compressed memory

Graphical panel: right-click → **TOOL reverseloop** → **ZRAM — memoria
compressa**, or `labwc-zram`.

It shows in real time:

- **active / inactive** status and autostart of the `zramswap` service;
- system RAM bar and zram swap bar;
- compression ratio and RAM actually used by zram;
- usage graph for the last 3 minutes;
- device, algorithm (`zstd`), size, `vm.swappiness`.

**Attiva zram** (Enable zram) and **Disattiva zram** (Disable zram) buttons:
they run `systemctl enable/disable --now zramswap` through `pkexec` and the
session's polkit agent. Enabling also turns on zram at boot.

From the terminal:

```bash
labwc-zram --status
labwc-zram --enable
labwc-zram --disable
```

Configuration: `/etc/default/zramswap` (`ALGO=zstd`, `PERCENT=50`,
`PRIORITY=100`). The installer always writes this configuration, even if you
choose not to enable zram right away.

![Pannello ZRAM](preview/zram.png)

> Note: the panel has been tested on Debian 13 with Python PyGObject/GTK3. If
> GTK isn't available, `labwc-zram --status` remains usable and the installer
> reports the missing dependency.

---

## Update check

When labwc starts, **if the check is enabled**, `labwc-update-check` waits for
an internet connection and compares:

- the installed version in `~/.local/share/labwc-q4os/version-info`;
- the online `VERSION` from the GitHub repository.

If the online version is newer, a **popup** appears with installed/available
versions and **closes by itself after 15 seconds**. Below the text there are
three buttons:

- **Chiudi** (Close) → closes the popup immediately without doing anything;
- **Copia stringa shell** (Copy shell string) → copies to the clipboard:
  ```bash
  curl -fsSL --proto '=https' --proto-redir '=https' --tlsv1.2 https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh | bash
  ```
- **Apri app per aggiornare** (Open app to update) → opens the panel
  (`labwc-update-gui`) and starts the terminal with the update command.

The update is **interactive**: `labwc-update-run` opens Terminator (or foot,
x-terminal-emulator, konsole) and immediately runs
`curl -fsSL .../bootstrap.sh | bash`. The installer **asks all the questions
again** (theme, Waybar/Fuzzel or Noctalia shell, touchscreen, LookSwitcher,
SDDM), so the new choices are applied. The terminal stays open at the end so
you can read any errors.

If no graphical terminal is available, the panel falls back to the old in-app
update (`pkexec` + progress bar + log). The check never installs anything on
its own: the update always starts from an explicit user action. If GTK isn't
available, a persistent Mako notification is used.

![Popup di aggiornamento](preview/update-popup.png)

The check has a dedicated panel:
right-click → **TOOL reverseloop → Controlli aggiornamenti script labwc-q4os**
(labwc-q4os script update checks) (`labwc-update-gui`), separate from ZRAM.

![Pannello aggiornamenti](preview/update-gui.png)

- **Controlla aggiornamenti all'avvio** (Check for updates at startup)
  checkbox → a regular user can **disable** it right away; to **re-enable** it
  the root password is required (`pkexec` + root-owned installed helper);
- default interval **6 hours**, adjustable from 1 to 24 hours;
- **Aggiorna ora** (Update now) → first runs a version check; if the installed
  version is the same as the online one it shows an “already installed”
  notice, if it's new it asks whether to copy the command or open it in the
  terminal (where the installer asks the questions again);
- **Controlla ora** (Check now) → immediate check;
- **Copia comando** (Copy command) → copies the bootstrap to the clipboard;
- **Apri repository** (Open repository);
- status of the last check / new version shown in the panel.

From the terminal:

```bash
labwc-update-check --status
labwc-update-check --once
labwc-update-check --enable    # chiede la password di root
labwc-update-check --disable   # disattivazione utente, senza password
labwc-update-check --set-interval 21600
```

The state is saved in:

```text
/etc/labwc-q4os/update-check.enabled        # flag root
~/.config/labwc/update-check.disabled       # disattivazione utente
~/.config/labwc/update-check.interval       # intervallo in secondi
~/.local/state/labwc-q4os/update-status.json
```

---

## Backup and restore

Every update sets aside **a single backup**: a snapshot of the configuration as
it was *before* being touched. The new backup replaces the old one, so the
folder doesn't grow with every update and doesn't fill the disk.

- **Where**: `~/.local/state/labwc-q4os/backups/` (a single folder, the most
  recent one).
- **When**: at the start of the installation, before the installer writes any
  file.
- **What it saves**: all the configurations the installer may modify —
  `labwc`, `waybar`, `fuzzel`, `mako`, `wlogout`, `gtk-3.0`, `gtk-4.0` in
  `~/.config`, the project's `.desktop` shortcuts and the system files (GRUB,
  keyboard, zramswap, sysctl, keyd, Chromium and Firefox policies).

**Restore, from the latest backup.** It is the installer's **first question**
and the default is **No**:

```text
Ripristinare la configurazione dall'ultimo backup? [s/N]   -> No
```

If you answer **yes** — or with `./install.sh --restore` — all the files
recorded in the backup go back to their place and the script **exits without
installing anything**. `--no-restore` skips the question; `--yes` asks nothing.
After restoring, log out and back in to apply the configuration.

<details>
<summary>Technical details (manifest, old formats, permissions)</summary>

The backup contains a `manifest.tsv` with one line per entry:
`tipo<TAB>percorso_nel_backup<TAB>percorso_originale`. The restore uses the
manifest, so it covers **all the files involved** and not just `~/.config`:
folders (replaced as a whole) and individual system files (written with
`sudo`). Backups created by previous versions, without a manifest, are
recognized by their known names (`config/*`, `system/grub.default`,
`system/keyboard`, `system/zramswap`, `system/99-labwc-performance.conf`,
`system/keyd-default.conf`, `system/zz-labwc-q4os-chromium`,
`system/labwc-q4os-extensions.json`,
`system/firefox-esr-distribution-policies.json`).

The new copy is prepared first and only then is the old one removed
(`backup_ensure` → `prune_backups`), so an interrupted update never leaves the
system without a backup. The restore **overwrites** the current state with the
backup's: changes made after the last update are lost.

</details>

## Labwc Doctor

Automatic checks and repair:

```bash
labwc-doctor
labwc-doctor --fix
labwc-doctor --fix-system
```

It checks:

- labwc and minimum version;
- essential and optional commands;
- `/dev/dri`, Wayland session and Waybar/Mako/swaybg processes;
- `XDG_RUNTIME_DIR` and permissions;
- XML of `rc.xml` and `menu.xml`, Waybar JSON, unresolved CSS tokens;
- theme, wallpaper, menu, favorites, Waybar, Fuzzel, Mako, wlogout;
- session `/usr/share/wayland-sessions/labwc.desktop`;
- display manager and Wayland support;
- XWayland and portals;
- zram, `vm.swappiness`, `vm.vfs_cache_pressure`;
- recent errors in `~/.local/state/labwc-q4os/session.log`.

`--fix` restores missing user files from the templates, regenerates theme and
menu, recreates the wallpaper and reloads the desktop. `--fix-system` also
restores the Wayland session with `sudo`. From the menu: **TOOL reverseloop →
Diagnostica e ripara desktop** (Diagnose and repair desktop).

---

## Waybar

Active modules:

| Module | Interaction |
|---|---|
| Menu icon launcher | Click: Fuzzel · right-click: Apps in the Labwc menu |
| Taskbar | Click: activate · middle: close · right: fullscreen |
| Clock | Click: calendar · tooltip: month |
| Tray | System applications |
| Audio | Click: `pavucontrol` |
| Network | Click: `nm-connection-editor` |
| Battery | Details with `upower` (if present) |
| CPU / RAM | Real-time usage |
| session icon | Click: session menu · right: swaylock |

The bar position (top or bottom) is chosen from **Preferenze della scrivania
Labwc** (Labwc desktop preferences) and saved in
`~/.config/labwc/bar-position`: it applies to both Waybar and Noctalia. The
**default is top**; the choice is also written into the Noctalia configuration
(`99-labwc-q4os.toml`) and applied via IPC with retries. When switching from
Noctalia to Waybar, the wallpaper is started and checked before stopping
Noctalia, so you don't end up with a black screen; Waybar retries once if the
first start fails.

The experimental workspace module (`wlr/workspaces`) isn't included in
Debian's Waybar package. The bar therefore uses the **taskbar** with the open
windows; to switch desktop use `Super + 1…4` (or the mouse wheel on the
desktop).

Files:

```text
~/.config/waybar/config.jsonc
~/.config/waybar/style.css
```

After a change: `Super + Shift + R`.

### Battery indicator at the bottom

In addition to Waybar's battery module, the desktop shows a small
**indicator at the bottom**: a battery body that fills according to the
percentage, the exact percentage and an outline with a **neon** effect in the
theme colors. It's transparent, doesn't steal focus and sits on the **left**,
**center** or **right** (default: left); it doesn't appear on PCs without a
battery.

It is configured from **Preferenze della scrivania Labwc** (Labwc desktop
preferences), with the change applied immediately:

- position: Left / Center / Right;
- **Percentage**: on/off (the battery drawing stays);
- **Icon**: on/off to show or hide the whole indicator (icon and percentage
  together), with `show_indicator` in the configuration file.

File: `~/.config/labwc/battery-indicator.conf`.

---

## Fuzzel

File: `~/.config/fuzzel/fuzzel.ini`.

- icons enabled;
- Inter font with fallback;
- rounded border, centered overlay;
- active theme colors.

Terminal usage:

```bash
fuzzel
printf 'Voce 1\nVoce 2\n' | fuzzel --dmenu
scelta="$(printf 'Si\nNo\n' | fuzzel --dmenu --prompt='Confermi? ')"
```

### Adding or removing a link in Fuzzel

Fuzzel shows links as normal `.desktop` applications. The **App in Fuzzel**
(Apps in Fuzzel) app (`labwc-fuzzel-apps`, right-click → *TOOL reverseloop →
App in Fuzzel*) does everything graphically: name, command with file picker,
comment and **icon selection** from the installed set or from a PNG/SVG.

![App in Fuzzel](preview/fuzzel-apps.png)

Removal is limited to entries created by the user in
`~/.local/share/applications`: system applications in
`/usr/share/applications` are never touched. If a user entry overrides a
system app, the app warns you that removing it will bring the system one back.

From the terminal:

```bash
labwc-fuzzel-apps --list
labwc-fuzzel-apps --add "Mio link" --exec "xdg-open https://example.com" \
    --icon web-browser --comment "Sito preferito"
labwc-fuzzel-apps --remove mio-link.desktop
```

Manual addition, if you prefer:

```ini
# ~/.local/share/applications/mio-link.desktop
[Desktop Entry]
Type=Application
Name=Mio link
Comment=Sito web preferito
Exec=xdg-open https://example.com
Icon=web-browser
Terminal=false
Categories=Network;
```

```bash
update-desktop-database ~/.local/share/applications
```

The link appears in Fuzzel and in the **Internet** category of the desktop
menu.

---

## Repository structure

<details>
<summary>Show technical details</summary>


```text
labwc-q4os/
├── install.sh                     # entry point
├── bootstrap.sh                   # one-liner: clone + install
├── VERSION                        # versione script
├── configs/
│   ├── labwc/rc.xml               # keybind, mouse, desktop
│   ├── labwc/autostart            # avvio sessione
│   ├── labwc/environment          # variabili Wayland
│   ├── waybar/config.jsonc
│   ├── waybar/style.css.in        # template colorato
│   ├── fuzzel/fuzzel.ini.in
│   ├── mako/config.in
│   ├── wlogout/{layout,style.css.in}
│   ├── gtk/settings.ini
│   ├── sddm/themes/{nordic-cobalt,muted-crimson,sage-emerald}/
│   │   └── {Main.qml,theme.conf,metadata.desktop}   # 3 login
│   └── themes/<tema>/{theme.conf,themerc}
├── scripts/
│   ├── generate-wallpapers.py     # sfondi con Pillow
│   ├── generate-icons.py          # icone SVG per i tre temi
│   ├── render-menu.py             # menu.xml dinamico
│   ├── labwc-theme-apply          # applica un tema
│   ├── labwc-theme-switcher       # selettore tema
│   ├── labwc-menu-editor          # aggiungi/rimuovi app
│   ├── labwc-reload               # reconfigure + Waybar
│   ├── labwc-screenshot           # grim + slurp
│   ├── labwc-zram                 # pannello GTK zram
│   ├── labwc-app-manager          # gestore app/preferite/categorie
│   ├── labwc-fuzzel-apps          # aggiungi/rimuovi app in Fuzzel, con icona
│   ├── labwc-minimized            # pipemenu finestre ridotte ad icona
│   ├── labwc-install-wizard        # wizard GTK colorato, avanti/indietro
│   ├── labwc-cage                  # app in Cage a schermo intero
│   ├── labwc-freetube              # FreeTube normale in labwc
│   ├── labwc-freetube-cage         # FreeTube in Cage con pulsante X
│   ├── freetube-close-overlay      # X sempre in primo piano dentro FreeTube (Cage)
│   ├── labwc-cage-help             # console AVVIA CAGE con esempi
│   ├── labwc-return                # torna da console/Cage a labwc
│   ├── labwc-audio-key             # helper root keyd per volume
│   ├── cage-with-help              # wrapper /usr/local/bin/cage con istruzioni
│   ├── labwc-update-check         # controllo versione online
│   ├── labwc-update-copy          # copia comando di aggiornamento
│   ├── labwc-update-popup         # popup 15 s: chiudi, copia, apri GUI
│   ├── labwc-update-run           # terminale col comando precompilato
│   ├── labwc-update-gui           # pannello + aggiornamento in-app
│   ├── labwc-update-toggle        # helper root per l'attivazione
│   ├── labwc-login-theme          # 3 schermate login + switch sfondo
│   ├── labwc-login-theme-apply    # helper root: applica tema SDDM
│   ├── labwc-preferences          # preferenze scrivania
│   ├── labwc-desktop              # cambio desktop 1-4
│   ├── labwc-desktop-state        # stato desktop per Waybar
│   ├── labwc-desktop-status       # indicatore [1] 2 3 4
│   ├── labwc-desktop-menu         # selettore desktop 1-4
│   ├── labwc-power-menu           # menu sessione Fuzzel/Zenity
│   ├── labwc-sysinfo              # versioni e informazioni sistema
│   ├── labwc-battery-indicator    # indicatore batteria in basso (neon)
│   ├── labwc-touchscreen          # rileva /dev/input/eventX del touchscreen
│   ├── labwc-touch-tap            # tap touch: 2 dita=destro, 3 dita=Esc
│   ├── labwc-session-launch      # wrapper sessione (login Plasma/SDDM)
│   ├── make-checksums             # rigenera SHA256SUMS per il bootstrap
│   ├── labwc-doctor               # diagnostica e riparazione
│   ├── labwc-session-start        # autostart sessione
│   ├── labwc-help                 # visualizzatore guida
│   ├── labwc-generate-wallpapers
│   ├── help.txt                   # guida italiana
│   └── validate.sh                # controlli statici e smoke test
├── configs/chromium/youtube-360/  # estensione locale YouTube a 360p (Chromium)
├── configs/firefox/youtube-360/   # estensione locale YouTube a 360p (Firefox ESR)
├── preview/                       # anteprime sfondi, icone, GUI
├── LICENSE
└── README.md
```

---

</details>

## Installed files

<details>
<summary>Show technical details</summary>


User configuration:

```text
~/.config/labwc/rc.xml
~/.config/labwc/menu.xml
~/.config/labwc/favorites.tsv
~/.config/labwc/placements.tsv
~/.config/labwc/themerc-override
~/.config/labwc/theme
~/.config/labwc/autostart
~/.config/labwc/environment
~/.config/labwc/help.txt
~/.config/labwc/login.conf
~/.config/labwc/shell
~/.config/labwc/touchscreen.enabled        # solo con touchscreen
~/.config/noctalia/config.toml             # solo con Noctalia v5
~/.config/waybar/config.jsonc
~/.config/waybar/style.css
~/.config/fuzzel/fuzzel.ini
~/.config/mako/config
~/.config/wlogout/layout
~/.config/wlogout/style.css
~/.config/gtk-3.0/settings.ini
~/.config/gtk-4.0/settings.ini
~/.local/share/applications/labwc-theme-switcher.desktop
~/.local/share/applications/labwc-menu-editor.desktop
~/.local/share/applications/labwc-help.desktop
~/.local/share/applications/labwc-zram.desktop
~/.local/share/applications/labwc-doctor.desktop
~/.local/share/applications/labwc-app-manager.desktop
~/.local/share/applications/labwc-fuzzel-apps.desktop
~/.local/share/applications/labwc-login-theme.desktop
~/.local/share/applications/labwc-preferences.desktop
~/.local/share/applications/labwc-sysinfo.desktop
```

Data and tools:

```text
~/.local/share/labwc-q4os/{themes,templates,wallpapers,scripts}
~/.local/bin/labwc-*
~/.local/state/labwc-q4os/session.log
~/.local/state/labwc-q4os/update-status.json
~/.config/labwc/update-check.enabled
~/.config/labwc/battery-indicator.conf
~/.local/share/labwc-q4os/backups/<data>/
```

System (with `sudo`):

```text
/usr/share/wayland-sessions/labwc.desktop
/etc/default/zramswap                         # sempre, zram attivabile dal menu
/etc/sysctl.d/99-labwc-performance.conf       # solo se swappiness attivo
```

---

</details>

## Testing and development

<details>
<summary>Show technical details</summary>


Static checks and smoke tests in a temporary HOME (they don't touch your
configuration):

```bash
./scripts/validate.sh
```

The script checks:

- `bash -n` on all scripts;
- Python compilation (including `labwc-zram --status`);
- Waybar and wlogout JSON;
- labwc XML;
- `+x` permissions;
- rendering of the three themes with no leftover `@@...@@` tokens;
- generation and validation of `menu.xml`;
- `shellcheck` if installed.

---

</details>

## Troubleshooting

<details>
<summary>Show technical details</summary>


**First of all: run the diagnostics**

```bash
labwc-doctor
labwc-doctor --fix
labwc-doctor --fix-system
```

The doctor checks configurations, permissions, session, bar, theme, menu,
zram, portals, XWayland and logs, and repairs missing user files. From the
menu: **TOOL reverseloop → Diagnostica e ripara desktop**.

**The Waybar session button did nothing**
Fixed: it now opens `labwc-power-menu` (Fuzzel/Zenity) with lock, log out,
suspend, reboot and shut down. If a system action is denied, check that
`lxpolkit` is running and that the `polkit` service is active.

**I can't add/remove an app from the menu**
Use **App nel menu Labwc** by right-clicking the row, or
**TOOL reverseloop → Gestisci app e preferite**. Fuzzel has no per-entry
context menu. Favorites are removed from the same app, with a **right-click on
the row** and “Rimuovi dai preferiti” (Remove from favorites).

**The Labwc session doesn't show up in the display manager**
Check that `/usr/share/wayland-sessions/labwc.desktop` exists. The display
manager must support Wayland: on some Q4OS installations with **TDM**, Wayland
sessions aren't listed. In that case you can start it from a TTY:

```bash
dbus-run-session labwc
```

or use SDDM as the display manager. The script doesn't change the display
manager so as not to alter the existing Q4OS configuration.

**Waybar doesn't start**
```bash
cat ~/.local/state/labwc-q4os/session.log
waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css
jq . ~/.config/waybar/config.jsonc
```

**The menu doesn't update**
```bash
labwc --reconfigure
# oppure
labwc-reload
```

**An app doesn't show up in the menu**
Check that the `.desktop` file has a valid `Exec` and that the program is
installed:

```bash
grep -E '^(Name|Exec|NoDisplay|Hidden)=' /usr/share/applications/nome.desktop
```

**The theme doesn't change after login**
`~/.config/labwc/theme` must contain exactly one of:
`nordic-cobalt`, `muted-crimson`, `sage-emerald`.

**Going back to TDM after installing SDDM**
```bash
sudo systemctl disable sddm.service
sudo systemctl enable tdm.service
sudo ln -sf /usr/lib/systemd/system/tdm.service /etc/systemd/system/display-manager.service
printf '/usr/sbin/tdm\n' | sudo tee /etc/X11/default-display-manager
```
The TDM path may be `/usr/sbin/tdm` or `/opt/trinity/bin/tdm`; check with
`command -v tdm` before overwriting the file.

**Restoring previous configurations**
Backups are in:

```text
~/.local/share/labwc-q4os/backups/<data>/
```

Copy them back into their respective `~/.config/` directories.

**Uninstalling the session**
```bash
rm -rf ~/.config/labwc ~/.config/waybar ~/.config/fuzzel ~/.config/mako ~/.config/wlogout
rm -f ~/.local/bin/labwc-*                 # helper del progetto
rm -f ~/.local/share/applications/labwc-*.desktop
rm -rf ~/.local/share/labwc-q4os ~/.local/state/labwc-q4os
sudo rm -f /usr/share/wayland-sessions/labwc.desktop
```
Noctalia settings (`~/.config/noctalia`) and system packages remain: remove
them separately only if you don't need them.
Remove zram/sysctl only if you don't need them:
```bash
sudo rm -f /etc/sysctl.d/99-labwc-performance.conf
sudo systemctl disable --now zramswap.service
```

</details>

---

## Security and behavior

<details>
<summary>Show technical details</summary>


- The script does **not** run as root; it uses `sudo` only for `apt`,
  `/usr/share/wayland-sessions` and files in `/etc`.
- It doesn't modify the display manager, the default session or the drivers.
  The GRUB menu is touched only if you answer yes to the 1-second timeout
  question (default no), with a backup of `/etc/default/grub`.
- Existing configurations are backed up before being replaced.
- `apt-get` uses `--no-install-recommends` and non-interactive options.
- No data is sent anywhere: wallpapers and menus are generated locally.
- Apps in the menu are filtered based on `NoDisplay`, `Hidden`, `TryExec`,
  existence of the executable and duplicates (same program).

</details>

### Code integrity check

The bootstrap **verifies the integrity** of the files against `SHA256SUMS` and
an anchor pinned in `bootstrap.sh`:

1. it clones `main` into a **private temporary directory** (it doesn't reuse
   writable caches and doesn't delete existing directories);
2. it checks that `origin` is exactly
   `https://github.com/reverseloop-dev/labwc-q4os`;
3. it compares the hash of `SHA256SUMS` with `MANIFEST_SHA256` in
   `bootstrap.sh`;
4. it runs `sha256sum -c --strict SHA256SUMS` on all project files.

If a file has been modified or the repository is a fork, the installation
stops. For an intentional fork: `LABWC_Q4OS_ALLOW_UNVERIFIED=1` (only for
`install.sh`; the bootstrap verifies the manifest anyway).

This is **integrity, not authenticity**: `bootstrap.sh`, the anchor and the
manifest all come from `main`. If an attacker compromises the whole repository
and the served bootstrap, they can rewrite all three. That's why the bootstrap
should be downloaded from an official release and compared with the published
hash, not run blindly from `main`.

Recommended manual check, before running the one-liner:

```bash
# scarica bootstrap e manifest, controlla l'hash del bootstrap
# (confrontalo con quello pubblicato nella release / nel commit ufficiale)
curl -fsSLO https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh
sha256sum bootstrap.sh

# ispeziona il codice e poi esegui
less bootstrap.sh
bash bootstrap.sh
```

To check a manual clone:

```bash
git remote -v          # deve essere reverseloop-dev/labwc-q4os
sha256sum -c --quiet SHA256SUMS
```

GPG/minisign signatures for releases are the recommended next step for real
authenticity.

---

## From MentisOS to labwc-q4os

labwc-q4os rises from the ashes of **MentisOS**, an earlier project of mine
that is now abandoned.

MentisOS wasn't just a lightweight, fast distribution. It was also a container
for applications I had created: some ran locally, others used artificial
intelligence APIs. Keeping it going required a dedicated ISO, separate
repositories for each application and system repositories to maintain over
time. It was an ambitious path, but the packaging and infrastructure work was
too much for the time available.

This script starts again from a solid base, **Debian/Q4OS**, and adds a
lightweight, polished, ready-configured labwc desktop. It doesn't build a new
distribution: it makes one usable right away. One step at a time, everything
that was in MentisOS — local apps and apps with AI APIs — will find its home
here.

For now the focus is **the graphical interface and performance**. Local web
apps, like those from [TuxLab](https://tuxlab.site), must run smoothly on
**very old PCs**, without giving up graphics, simplicity and basic features.

I want a desktop that is **accessible to everyone**. A concrete example: on
Vinted a used Toshiba or Acer netbook that is 10–15 years old or more can be
found for 15 or 20 euros. With labwc-q4os it can become useful again for
browsing, writing and using web apps. The rest — new apps and new features —
will come one step at a time.

And, between us: **let's save Chromebooks and old netbooks from certain
death**.

## Future developments

The journey is still long, but the next step is already clear. Later on I want
to dig deeper into **Cage** (the Wayland compositor in kiosk mode:
https://github.com/cage-kiosk/cage) to expand the project and make it even more
complete.

The goal is an **ultra-lightweight** boot mode, based only on a **text menu**
(a character-based screen, with no graphical desktop) from which applications
are launched directly in Cage kiosk mode. This way only the compositor and the
app stay running, with minimal resource and battery usage. It is designed
mainly for machines with **1 GB of RAM**, always on a Debian base.

The plan includes:

- **Shell menu utility**: a small dedicated application to add, edit and
  organize menu entries without having to edit configuration files by hand.
- **Optimized core apps**: starting with the ones I use and test most in this
  mode — **Chromium**, **Firefox ESR** and **FreeTube** — with the tweaks needed
  for kiosk use.
- **Exiting the app**: Cage launches the window full screen, without
  decorations and without close buttons. So an **X** or a dedicated
  button/shortcut is needed to close the app and return to the menu.

In situations like a train journey, usage is generally tied to a single
activity at a time: reading with a PDF reader, playing videos on YouTube or
browsing the web with Chromium or Firefox ESR. Limiting the environment to a
single active application helps keep the system lean, reducing power
consumption and simplifying use on the move.

## Testing and acknowledgements

Testing was done both on a **virtual machine** and on a **real PC**. 
To get a complete picture and also try the **touchscreen**, I bought a
**Lenovo Chromebook E300**, strictly second-hand and worth 15 euros.

The Chromebook's **firmware** (the basic program that starts the computer) was
modified thanks to **MrChromebox**: https://docs.mrchromebox.tech/

**Caution before buying a Chromebook.** On a Chromebook, modifying the
firmware is **required to install Linux**. Before buying one, check that the
model is compatible on the MrChromebox site:
https://docs.mrchromebox.tech/ — If instead you buy a regular **notebook** or a
**netbook** (a small laptop), no firmware modification is needed.

The idea of using **labwc** (the lightweight desktop of this project) comes
from the advice of **Riccardo Palombo**: https://www.youtube.com/@RiccardoPalombo

🔋 ***Battery life and future experiments***

The **labwc + cage** combination slashes background consumption, drastically improving battery life on old laptops.

Future experiment (nerds only), in my spare time: create an **ultra-minimal** session with just cage and a text menu in the shell, cutting out everything superfluous **to push** power efficiency and RAM savings **to the limit**. With this mode, not even old netbooks **with 1 GB of RAM** will be allowed to retire. 😊

---

## Project numbers

All numbers come from [`CHANGELOG.md`](CHANGELOG.md): each entry is a change
recorded in a release. The areas are a keyword-based estimate (an entry can
touch several aspects; here the category with the most keywords counts, so
each entry is counted only once).

### Numbers at a glance

| Indicator | Value |
| --- | ---: |
| Release sections in the CHANGELOG (from 1.0 to 1.28.12) | **74** |
| Total entries/changes in the CHANGELOG | **232** |
| Bugs fixed | **10** |
| New features | **24** |
| Improvements and optimizations | **8** |
| Theme and interface changes | **53** |
| Installer and compatibility changes | **101** |
| Documentation changes | **9** |
| Other / technical notes and maintenance | **27** |
| Scripts in the repository | **59** |
| Files in the repository (excluding development artifacts) | **149** |
| Lines of script code (Bash and Python) | **18.146** |
| Included themes | **3** |

### What changed over time

- **1.0 → 1.8**: the Labwc desktop is born with themes, Waybar, Fuzzel, Mako,
  wlogout, menu and first fixes.
- **1.9 → 1.13**: installer, updates, SDDM login and automatic configuration.
- **1.14 → 1.19**: YouTube integration (360p), browsers, GTK wizard and
  gtk-pipe-viewer.
- **1.20 → 1.22**: **Cage** for full-screen apps, FreeTube, Firefox ESR,
  touchscreen, refined ZRAM, reliable FreeTube closing and definitive exit from
  Cage with `exit`.
- **1.23 → 1.27**: screen scaling in Rust, battery in Cage with **Ctrl+.**,
  **HUD** and **labwc-bluetooth**, menu without duplicates with user apps in
  TOOL reverseloop, **tone-on-tone logo** on the login screen as a pattern,
  **single backup with rollback**, **Spec Kit** workflow and README with
  collapsible technical sections.

---

## Language and translations

This is an **Italian project**: Italian is the default language and the default
installation choices stay in Italian.

An **English translation** has been added for:

- the project’s **apps** and graphical tools (wizard, Preferences and GTK
  interfaces) when the PC uses an English locale (`LANG`/`LC_ALL` starting
  with `en`);
- the **scripts** and installer questions;
- the **documentation**: this page is the English version of
  [`README.md`](README.md).

You can force the language with `LABWC_Q4OS_LANG=it` or `LABWC_Q4OS_LANG=en`.
With no variables set, the default remains **Italian**.

## Transparency: FreeTube is third-party software

**FreeTube is free/open-source software developed by the FreeTube project.**
It is **not a Google or YouTube product**, it is not affiliated with or
endorsed by Google/YouTube, and it is not a product of reverseloop-dev or
labwc-q4os.

labwc-q4os only **installs and integrates** it with Cage and with the close
button: we do not control its code, we are not responsible for it and we give
no warranty about its behaviour or the content it displays.

- Official website: <https://freetubeapp.io/>
- Source code and project: <https://github.com/FreeTubeApp/FreeTube>
- FreeTube licence: see the official repository.

## Screenshots

| Waybar (blue theme) | Noctalia v5 (blue theme) |
|---|---|
| ![Desktop with Waybar](preview/desktop-waybar-blue.png) | ![Desktop with Noctalia](preview/desktop-noctalia-blue.png) |

In Cage the battery HUD stays visible inside the chosen app, even fullscreen:

| Firefox ESR in Cage | FreeTube in Cage |
|---|---|
| ![Battery in Firefox Cage](preview/firefox-cage-battery.png) | ![Battery in FreeTube Cage](preview/freetube-cage-battery.png) |

---

## License

MIT — see [LICENSE](LICENSE).

Project and design: **reverseloop-dev**.
Issues and pull requests: https://github.com/reverseloop-dev/labwc-q4os

🇮🇹 [Leggi in italiano](README.md)
