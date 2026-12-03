#!/usr/bin/env bash
# =============================================================================
#  trinity-q4os 32-bit — ottimizzazione estrema della sessione Trinity
#  https://github.com/reverseloop-dev/icewm-q4os-32bit
#
#  Non installa un desktop: modifica solo la sessione Trinity/Q4OS esistente.
#  Installa Falkon e NetSurf, opzionalmente Firefox ESR con add-on, XPq4,
#  LookSwitcher; configura zram, swappiness e la sessione TDE per 254 MB RAM.
#
#  Uso:
#    ./install.sh --yes
#    ./install.sh --browser both --addons --xpq4 --lookswitcher
# =============================================================================
set -Eeuo pipefail
PATH="/opt/trinity/bin:/usr/local/sbin:/usr/sbin:/sbin:$PATH"

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
STATE="${XDG_STATE_HOME:-$HOME/.local/state}/trinity-q4os"
CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
BIN="$HOME/.local/bin"
BACKUP_ROOT="$STATE/backups"
BACKUP_KEEP=3
BACKUP_DIR="$BACKUP_ROOT/$(date +%Y%m%d-%H%M%S)"
TDEHOME="${TDEHOME:-$HOME/.trinity}"
TDE_CFG="$TDEHOME/share/config"

ASSUME_YES=0
PLAN_ONLY=0
SKIP_APT=0
FORCE_OS=0
WANT_BROWSER=""
WANT_ADDONS=""
WANT_XPQ4=""
WANT_LOOKSWITCHER=""
ENABLE_ZRAM=""
ENABLE_SWAPPINESS=""
SWAPPINESS_VALUE=100
KEEP_NETWORK_UI=0
REMOVE_ICEVM=0
LOCK_MODE=""
WALLPAPER=""

C_BOLD=""; C_RESET=""; C_DIM=""
if [ -t 1 ]; then
    C_BOLD=$'\033[1m'; C_RESET=$'\033[0m'; C_DIM=$'\033[2m'
fi

log() { printf '\n%s[trinity-q4os]%s %s\n' "$C_BOLD" "$C_RESET" "$*"; }
ok() { printf '[  OK  ] %s\n' "$*"; }
info() { printf '[ info ] %s\n' "$*"; }
warn() { printf '[ warn ] %s\n' "$*" >&2; }
die() { printf '[ errore ] %s\n' "$*" >&2; exit 1; }
have() { command -v "$1" >/dev/null 2>&1; }

usage() {
    cat <<'EOF'
trinity-q4os 32-bit — ottimizzazione della sessione Trinity per 254 MB

Uso: ./install.sh [opzioni]

Opzioni:
  --browser NOME       Browser: falkon|netsurf|both|none (default: both)
  --addons             Installa Firefox ESR + uBlock Origin, Privacy Badger,
                       enhanced-h264ify e YouTube 360p (default con --yes)
  --no-addons          Non installare Firefox ESR e gli add-on
  --xpq4 / --no-xpq4   Scarica l'installer XPq4 per Trinity (default con --yes)
  --lookswitcher       Installa LookSwitcher (selettore temi Trinity)
  --no-lookswitcher    Non installare LookSwitcher
  --zram / --no-zram   Attiva/disattiva zram lz4 (default: attivo)
  --swappiness N       vm.swappiness (default: 100)
  --no-swappiness      Non modificare vm.swappiness
  --keep-network-ui    Tiene nm-applet/tdenetworkmanager (piu' RAM)
  --no-lock            Disattiva il locker TDE (~28 MB) e usa slock a mano
  --tde-lock           Mantiene il locker TDE automatico
  --remove-icewm       Disattiva la sessione IceWM nel login
  --yes                Non chiedere conferma; Trinity resta il default
  --plan               Mostra il piano, non modifica nulla
  --skip-apt           Solo configurazione, nessun pacchetto
  --force-os           Procedi anche su distribuzioni non Debian/Q4OS
  -h, --help           Mostra questo aiuto

Lo script va eseguito come utente normale, non come root.
Le configurazioni vengono salvate in ~/.local/state/trinity-q4os/backups/.
Dopo l'esecuzione fai logout/login per applicare le impostazioni TDE.
EOF
}

while [ "$#" -gt 0 ]; do
    case "$1" in
        --browser)
            [ "$#" -ge 2 ] || die "--browser richiede un valore"
            WANT_BROWSER="$2"; shift 2 ;;
        --browser=*) WANT_BROWSER="${1#*=}"; shift ;;
        --falkon) WANT_BROWSER=falkon; shift ;;
        --netsurf) WANT_BROWSER=netsurf; shift ;;
        --no-browser) WANT_BROWSER=none; shift ;;
        --addons) WANT_ADDONS=1; shift ;;
        --no-addons) WANT_ADDONS=0; shift ;;
        --xpq4) WANT_XPQ4=1; shift ;;
        --no-xpq4) WANT_XPQ4=0; shift ;;
        --lookswitcher) WANT_LOOKSWITCHER=1; shift ;;
        --no-lookswitcher) WANT_LOOKSWITCHER=0; shift ;;
        --zram) ENABLE_ZRAM=1; shift ;;
        --no-zram) ENABLE_ZRAM=0; shift ;;
        --swappiness)
            [ "$#" -ge 2 ] || die "--swappiness richiede un numero"
            SWAPPINESS_VALUE="$2"; ENABLE_SWAPPINESS=1; shift 2 ;;
        --swappiness=*) SWAPPINESS_VALUE="${1#*=}"; ENABLE_SWAPPINESS=1; shift ;;
        --no-swappiness) ENABLE_SWAPPINESS=0; shift ;;
        --keep-network-ui) KEEP_NETWORK_UI=1; shift ;;
        --no-lock|--slock) LOCK_MODE=slock; shift ;;
        --tde-lock) LOCK_MODE=tde; shift ;;
        --remove-icewm) REMOVE_ICEVM=1; shift ;;
        --yes) ASSUME_YES=1; shift ;;
        --plan|--dry-run) PLAN_ONLY=1; shift ;;
        --skip-apt) SKIP_APT=1; shift ;;
        --force-os) FORCE_OS=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) die "Opzione sconosciuta: $1 (usa --help)" ;;
    esac
done

case "${WANT_BROWSER:-both}" in
    falkon|netsurf|both|none) ;;
    *) die "Valore --browser non valido: $WANT_BROWSER (falkon|netsurf|both|none)" ;;
esac
[ -n "$WANT_BROWSER" ] || WANT_BROWSER=both
[ "$SWAPPINESS_VALUE" -ge 0 ] 2>/dev/null && [ "$SWAPPINESS_VALUE" -le 200 ] ||
    die "swappiness non valida: $SWAPPINESS_VALUE (0-200)"

# -----------------------------------------------------------------------------
# Controlli
# -----------------------------------------------------------------------------
[ "$(id -u)" -eq 0 ] && die "Non eseguire come root: usa un utente normale con sudo."
have sudo || die "sudo non trovato."
have apt-get || { [ "$FORCE_OS" -eq 1 ] || die "apt-get non trovato."; }

OS_ID=""; OS_LIKE=""; OS_NAME="sconosciuto"
if [ -r /etc/os-release ]; then
    # shellcheck disable=SC1091
    . /etc/os-release
    OS_ID="${ID:-}"; OS_LIKE="${ID_LIKE:-}"; OS_NAME="${PRETTY_NAME:-$OS_ID}"
fi
case " $OS_ID $OS_LIKE " in
    *debian*|*q4os*|*ubuntu*) ok "Sistema: $OS_NAME" ;;
    *) [ "$FORCE_OS" -eq 1 ] || die "Sistema non Debian/Q4OS ($OS_NAME). Usa --force-os."
       warn "Sistema non Debian/Q4OS ($OS_NAME): proseguo per richiesta." ;;
esac
if ! have starttde && [ ! -d /etc/trinity ] && ! dpkg -s tdebase-trinity >/dev/null 2>&1; then
    die "Trinity non rilevato: questo script modifica solo una sessione Trinity Q4OS."
fi

MEM_TOTAL_KB="$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null || echo 0)"
ARCH="$(dpkg --print-architecture 2>/dev/null || uname -m)"
if [ "$MEM_TOTAL_KB" -gt 0 ] && [ $((MEM_TOTAL_KB / 1024)) -gt 1024 ]; then
    warn "RAM ${MEM_TOTAL_KB} kB: le ottimizzazioni restano sicure ma sono pensate per <= 1 GB."
fi
info "Architettura: $ARCH, RAM: $((MEM_TOTAL_KB / 1024)) MB"
# Sotto 512 MB il locker TDE costa ~28 MB: default slock manuale.
if [ -z "$LOCK_MODE" ]; then
    if [ "$MEM_TOTAL_KB" -gt 0 ] && [ $((MEM_TOTAL_KB / 1024)) -lt 512 ]; then
        LOCK_MODE=slock
    else
        LOCK_MODE=tde
    fi
fi

# Default coerenti con --yes.
if [ "$ASSUME_YES" -eq 1 ]; then
    [ -n "$WANT_ADDONS" ] || WANT_ADDONS=1
    [ -n "$WANT_XPQ4" ] || WANT_XPQ4=1
    [ -n "$WANT_LOOKSWITCHER" ] || WANT_LOOKSWITCHER=1
    [ -n "$ENABLE_ZRAM" ] || ENABLE_ZRAM=1
    [ -n "$ENABLE_SWAPPINESS" ] || ENABLE_SWAPPINESS=1
else
    [ -n "$WANT_ADDONS" ] || WANT_ADDONS=0
    [ -n "$WANT_XPQ4" ] || WANT_XPQ4=0
    [ -n "$WANT_LOOKSWITCHER" ] || WANT_LOOKSWITCHER=0
    [ -n "$ENABLE_ZRAM" ] || ENABLE_ZRAM=1
    [ -n "$ENABLE_SWAPPINESS" ] || ENABLE_SWAPPINESS=1
fi

if [ "$PLAN_ONLY" -eq 1 ]; then
    cat <<EOF

Piano trinity-q4os ($OS_NAME, $ARCH, $((MEM_TOTAL_KB / 1024)) MB)
  Browser ............ $(case "$WANT_BROWSER" in falkon) echo Falkon;; netsurf) echo NetSurf;; both) echo "Falkon + NetSurf";; *) echo nessuno;; esac)
  Add-on Firefox ..... $([ "$WANT_ADDONS" -eq 1 ] && echo "uBlock Origin, Privacy Badger, enhanced-h264ify, YouTube 360p" || echo no)
  XPq4 ............... $([ "$WANT_XPQ4" -eq 1 ] && echo "download installer" || echo no)
  LookSwitcher ....... $([ "$WANT_LOOKSWITCHER" -eq 1 ] && echo si || echo no)
  zram ............... $([ "$ENABLE_ZRAM" -eq 1 ] && echo "lz4, 50%, priorita' 100" || echo no)
  swappiness ......... $([ "$ENABLE_SWAPPINESS" -eq 1 ] && echo "$SWAPPINESS_VALUE" || echo invariato)
  Rete UI ............ $([ "$KEEP_NETWORK_UI" -eq 1 ] && echo "nm-applet + tdenetworkmanager" || echo "disattivata (nmcli/nmtui)")
  Lock schermo ....... $([ "$LOCK_MODE" = slock ] && echo "slock manuale (TDE locker off, -28 MB)" || echo "locker TDE")
  Sessione TDE ....... compositing off, effetti off, niente restore sessione,
                       klipper/kaccess/kmix/artsd/kdeconnect/welcome off
  Backup ............. $BACKUP_DIR
EOF
    exit 0
fi

# -----------------------------------------------------------------------------
# Backup
# -----------------------------------------------------------------------------
backup_path() {
    local src="$1" rel="$2"
    [ -e "$src" ] || return 0
    mkdir -p "$(dirname "$BACKUP_DIR/$rel")"
    cp -a "$src" "$BACKUP_DIR/$rel"
}
backup_path "$TDE_CFG" "trinity/share/config"
backup_path "$CONFIG/autostart" "config/autostart"
backup_path "$TDEHOME/Autostart" "trinity/Autostart"
backup_path /etc/default/zramswap "system/zramswap"
backup_path /etc/sysctl.d/99-trinity-q4os.conf "system/sysctl.conf"
mkdir -p "$BACKUP_ROOT"
ln -sfn "$BACKUP_DIR" "$BACKUP_ROOT/latest"
info "Backup: $BACKUP_DIR"
if [ "$(find "$BACKUP_ROOT" -maxdepth 1 -type d -name '20*' | wc -l)" -gt "$BACKUP_KEEP" ]; then
    find "$BACKUP_ROOT" -maxdepth 1 -type d -name '20*' | sort | head -n -"$BACKUP_KEEP" |
        xargs -r rm -rf
fi

# -----------------------------------------------------------------------------
# Pacchetti
# -----------------------------------------------------------------------------
apt_install() {
    [ "$SKIP_APT" -eq 1 ] && { warn "skip-apt: non installo $*"; return 0; }
    sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y \
        --no-install-recommends -o Dpkg::Options::=--force-confdef \
        -o Dpkg::Options::=--force-confold "$@"
}

if [ "$SKIP_APT" -ne 1 ]; then
    log "Aggiornamento indici APT..."
    sudo env DEBIAN_FRONTEND=noninteractive apt-get update -qq || warn "apt update non riuscito: uso gli indici esistenti."
fi

pkgs=()
case "$WANT_BROWSER" in
    falkon) pkgs+=(falkon) ;;
    netsurf) pkgs+=(netsurf-gtk) ;;
    both) pkgs+=(falkon netsurf-gtk) ;;
esac
[ "$ENABLE_ZRAM" -eq 1 ] && pkgs+=(zram-tools)
[ "$WANT_ADDONS" -eq 1 ] && pkgs+=(firefox-esr curl ca-certificates)
[ "$LOCK_MODE" = slock ] && pkgs+=(slock)
pkgs+=(feh)
have python3 || pkgs+=(python3)
if [ "${#pkgs[@]}" -gt 0 ]; then
    log "Installazione: ${pkgs[*]}"
    apt_install "${pkgs[@]}" || warn "Alcuni pacchetti non sono stati installati."
fi

# -----------------------------------------------------------------------------
# Memoria: zram, swappiness, journald, servizi non essenziali
# -----------------------------------------------------------------------------
if [ "$ENABLE_ZRAM" -eq 1 ]; then
    log "Configurazione zram lz4..."
    sudo install -d -m 0755 /etc/default
    printf '%s\n' \
        '# Generato da trinity-q4os 32-bit' \
        'ALGO=lz4' \
        'PERCENT=50' \
        'PRIORITY=100' | sudo tee /etc/default/zramswap >/dev/null
    sudo systemctl enable zramswap.service >/dev/null 2>&1 || true
    sudo systemctl restart zramswap.service >/dev/null 2>&1 || true
    if have zramctl && [ -n "$(zramctl 2>/dev/null)" ]; then
        ok "zram attivo: $(zramctl --noheadings --output NAME,ALGORITHM,DISKSIZE 2>/dev/null | head -n1)"
    else
        warn "zram non attivo: controlla zramswap.service."
    fi
fi

if [ "$ENABLE_SWAPPINESS" -eq 1 ]; then
    log "Parametri VM per RAM compressa..."
    sudo install -d -m 0755 /etc/sysctl.d
    sudo tee /etc/sysctl.d/99-trinity-q4os.conf >/dev/null <<EOF
# trinity-q4os 32-bit — PC con poca RAM
vm.swappiness=$SWAPPINESS_VALUE
vm.vfs_cache_pressure=50
vm.dirty_ratio=20
vm.dirty_background_ratio=5
vm.min_free_kbytes=4096
kernel.sched_autogroup_enabled=1
EOF
    sudo sysctl --system >/dev/null 2>&1 || true
    ok "swappiness=$SWAPPINESS_VALUE, vfs_cache_pressure=50"
fi

log "Riduzione log e servizi non essenziali..."
sudo install -d -m 0755 /etc/systemd/journald.conf.d
sudo tee /etc/systemd/journald.conf.d/99-trinity-q4os.conf >/dev/null <<'EOF'
[Journal]
Storage=volatile
RuntimeMaxUse=12M
SystemMaxUse=12M
EOF
sudo systemctl restart systemd-journald.service >/dev/null 2>&1 || true

for unit in ModemManager.service cups-browsed.service packagekit.service \
    unattended-upgrades.service apt-daily.timer apt-daily-upgrade.timer \
    man-db.timer e2scrub_all.timer; do
    if systemctl list-unit-files "$unit" >/dev/null 2>&1 &&
        systemctl is-enabled "$unit" >/dev/null 2>&1; then
        sudo systemctl disable --now "$unit" >/dev/null 2>&1 || true
    fi
done
ok "Servizi opzionali disattivati."

# -----------------------------------------------------------------------------
# Configurazione TDE
# -----------------------------------------------------------------------------
cfg_set() {
    local file="$1" group="$2" key="$3" value="$4"
    # kwriteconfig codifica le chiavi con [] (%5b): usa il writer diretto.
    if have kwriteconfig && [[ "$key" != *"["* ]]; then
        kwriteconfig --file "$file" --group "$group" --key "$key" "$value" >/dev/null 2>&1 || true
    else
        python3 - "$TDE_CFG/$file" "$group" "$key" "$value" <<'PY'
import sys
path, group, key, value = sys.argv[1:5]
try:
    lines = open(path, encoding="utf-8", errors="replace").read().splitlines()
except OSError:
    lines = []
out = []
cur = None
done = False
group_seen = False
for line in lines:
    s = line.strip()
    if s.startswith("[") and s.endswith("]"):
        if cur == group and not done:
            out.append(f"{key}={value}")
            done = True
        cur = s[1:-1]
        group_seen = group_seen or cur == group
    elif cur == group and not done and s.split("=", 1)[0].strip() == key:
        out.append(f"{key}={value}")
        done = True
        continue
    out.append(line)
if cur == group and not done:
    out.append(f"{key}={value}")
    done = True
if not group_seen:
    out += ["", f"[{group}]", f"{key}={value}"]
open(path, "w", encoding="utf-8").write("\n".join(out) + "\n")
PY
    fi
}

log "Ottimizzazione sessione Trinity..."
mkdir -p "$TDE_CFG"
# Sfondi del progetto: uno solo sul desktop, gli altri restano disponibili.
WALL_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/trinity-q4os/wallpapers"
mkdir -p "$WALL_DIR"
if [ -d "$REPO_DIR/configs/wallpapers" ]; then
    cp -a "$REPO_DIR/configs/wallpapers/." "$WALL_DIR/"
fi
WALLPAPER="$WALL_DIR/nordic-cobalt.png"
[ -f "$WALLPAPER" ] || WALLPAPER=""
# Compositing ed effetti: niente OpenGL, niente animazioni.
cfg_set kwinrc Compositing Enabled false
cfg_set kwinrc Compositing Backend 0
cfg_set kwinrc Windows AnimateMinimize false
cfg_set kwinrc Windows AnimateClose false
cfg_set kwinrc Windows UseTranslucency false
for effect in MinimizeAnimation DimInactive Fade Translucency CoverSwitch \
    PresentWindows ShiftSwitch Slide Scale TitleBar DesktopGrid Cube Explosion; do
    cfg_set kwinrc "Effect-$effect" Enabled false
done
cfg_set kdeglobals KDE AnimationDurationFactor 0
cfg_set kdeglobals KDE ShowIconsOnPushButtons false
cfg_set kdeglobals General XftAntialias false
cfg_set kdeglobals General SoundSystem ""
# Desktop: nessuna icona, sfondo gia' pronto.
cfg_set kdesktoprc Desktop ShowIcons false
cfg_set kdesktoprc Background CommonBackground false
cfg_set ksplashrc KSplash Theme None
cfg_set ksplashrc KSplash Engine none
cfg_set kdesktoprc ScreenSaver Enabled false
cfg_set kdesktoprc ScreenSaver Lock false
cfg_set kdesktoprc ScreenSaver DelaySaverStart false
# Q4OS/Trinity usa il gruppo [Desktop0], non [Background].
cfg_set kdesktoprc Desktop0 BackgroundMode NoBackground
cfg_set kdesktoprc Desktop0 Color1 "7,13,26"
if [ -n "$WALLPAPER" ]; then
    cfg_set kdesktoprc Desktop0 Wallpaper "$WALLPAPER"
    cfg_set kdesktoprc Desktop0 "Wallpaper[\$e]" "$WALLPAPER"
fi
cfg_set kdesktoprc Desktop0 WallpaperMode ScaleAndCrop
# Rimuove chiavi vecchie/codificate che tengono il fondo blu.
if [ -r "$TDE_CFG/kdesktoprc" ]; then
    sed -i '/^Wallpaper%5b.*=/d' "$TDE_CFG/kdesktoprc"
    python3 - "$TDE_CFG/kdesktoprc" <<'PY' 2>/dev/null || true
import sys
p = sys.argv[1]
lines = open(p, encoding="utf-8", errors="replace").read().splitlines()
out, group = [], None
for line in lines:
    s = line.strip()
    if s.startswith("[") and s.endswith("]"):
        group = s[1:-1]
    if group == "Background" and s.startswith("Mode="):
        continue
    out.append(line)
open(p, "w", encoding="utf-8").write("\n".join(out) + "\n")
PY
fi
# Meno demoni e servizi TDE.
cfg_set kdedrc General CheckSycoca false
cfg_set kdedrc General Autoload true
cfg_set klipperrc General AutoStart false
cfg_set klipperrc General SyncClipboards false
cfg_set kaccessrc General Enabled false
cfg_set khotkeysrc General Enabled false
cfg_set kwalletrc Wallet Enabled false
cfg_set kwalletrc Wallet FirstUse false
cfg_set kcmartsrc Arts StartServer false
cfg_set kmixrc Global AutoStart false
cfg_set nepomukstrigirc "main Settings" NepomukEnabled false
cfg_set nepomukstrigirc "main Settings" StrigiEnabled false
cfg_set ksmserverrc General loginMode emptySession
ok "Twin senza compositing/effetti, desktop senza icone, sessione vuota."

# Autostart di sistema non necessario.
hide_autostart() {
    local name="$1" dest="$CONFIG/autostart/$1"
    mkdir -p "$CONFIG/autostart"
    # Alcune voci sono symlink a file di sistema: sostituisci il link, non il target.
    rm -f "$dest"
    printf '[Desktop Entry]\nType=Application\nHidden=true\n' > "$dest"
}
hide_autostart org.kde.kdeconnect.daemon.desktop
hide_autostart geoclue-demo-agent.desktop
hide_autostart q4os-welcome-screen5.desktop
hide_autostart vboxgutils_inst.desktop
if [ "$KEEP_NETWORK_UI" -eq 1 ]; then
    rm -f "$CONFIG/autostart/nm-applet.desktop"
else
    hide_autostart nm-applet.desktop
fi
# emptySession non avvia il pannello: fallback XDG affidabile.
cat > "$CONFIG/autostart/trinity-kicker.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Trinity panel
Exec=/opt/trinity/bin/kicker
Terminal=false
EOF
cat > "$CONFIG/autostart/zz-trinity-q4os-trim.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Trinity Q4OS trim RAM
Exec=$BIN/trinity-q4os-trim
Terminal=false
EOF
ok "Autostart ridotto e pannello kicker garantito."

# Trim dei processi TDE avviati da tdeinit/ksmserver.
mkdir -p "$BIN" "$TDEHOME/Autostart" "$CONFIG/trinity-q4os"
printf '%s\n' "$KEEP_NETWORK_UI" > "$CONFIG/trinity-q4os/keep-network-ui"
cat > "$BIN/trinity-q4os-trim" <<'EOF'
#!/usr/bin/env bash
# Trim dei processi Trinity non essenziali sui PC con 256 MB.
set -u
sleep 5
# Con loginMode=emptySession TDE non ripristina kicker: avvialo sempre.
if ! pgrep -x kicker >/dev/null 2>&1; then
    DISPLAY=${DISPLAY:-:0} setsid /opt/trinity/bin/kicker >/dev/null 2>&1 &
fi
# Fallback sfondo se kdesktop non applica il wallpaper.
wall="${XDG_DATA_HOME:-$HOME/.local/share}/trinity-q4os/wallpapers/nordic-cobalt.png"
if command -v feh >/dev/null 2>&1 && [ -f "$wall" ]; then
    DISPLAY=${DISPLAY:-:0} feh --no-fehbg --bg-fill "$wall" >/dev/null 2>&1 || true
fi
keep_network="$(cat "${XDG_CONFIG_HOME:-$HOME/.config}/trinity-q4os/keep-network-ui" 2>/dev/null || echo 0)"
killp() { pkill -x "$1" >/dev/null 2>&1 || true; }
killf() { pgrep -f "$1" 2>/dev/null | xargs -r kill >/dev/null 2>&1 || true; }
killp klipper
killp kaccess
killp kmix
killp artsd
killp kdeconnectd
killp kclock.kss
killf '[w]elcome-screen'
command -v xset >/dev/null 2>&1 && DISPLAY=${DISPLAY:-:0} xset s off >/dev/null 2>&1 || true
if [ "$keep_network" != "1" ]; then
    killp nm-applet
    killf '[t]denetworkmanager'
fi
exit 0
EOF
chmod 0755 "$BIN/trinity-q4os-trim"
cat > "$TDEHOME/Autostart/zz-trinity-q4os-trim.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Trinity Q4OS trim RAM
Exec=$BIN/trinity-q4os-trim
Terminal=false
EOF
ok "Trim sessione: klipper, kaccess, kmix, artsd, kdeconnect, welcome, rete UI."

# Hook in starttde: con emptySession TDE non avvia kicker e resta sul blu.
cat > "$BIN/trinity-q4os-session" <<'EOF'
#!/bin/sh
# Avvia pannello e sfondo dopo che tdeinit/ksmserver sono pronti.
export PATH="/opt/trinity/bin:/usr/local/bin:/usr/bin:/bin:/usr/games"
sleep 3
if ! pgrep -x kicker >/dev/null 2>&1; then
    DISPLAY=${DISPLAY:-:0} /opt/trinity/bin/kicker >/dev/null 2>&1 &
fi
sleep 2
wall="${XDG_DATA_HOME:-$HOME/.local/share}/trinity-q4os/wallpapers/nordic-cobalt.png"
if command -v feh >/dev/null 2>&1 && [ -f "$wall" ]; then
    DISPLAY=${DISPLAY:-:0} feh --no-fehbg --bg-fill "$wall" >/dev/null 2>&1 || true
fi
exec "$HOME/.local/bin/trinity-q4os-trim"
EOF
chmod 0755 "$BIN/trinity-q4os-session"
if ! grep -q 'trinity-q4os session hook' /opt/trinity/bin/starttde 2>/dev/null; then
    sudo cp -a /opt/trinity/bin/starttde /opt/trinity/bin/starttde.trinity-q4os-orig
    sudo python3 - <<'PY'
p = "/opt/trinity/bin/starttde"
s = open(p, encoding="utf-8").read()
hook = ('# trinity-q4os session hook\n'
        '( sleep 8; "$HOME/.local/bin/trinity-q4os-session" >/dev/null 2>&1 & ) &\n')
if "# trinity-q4os session hook" not in s:
    s = s.replace("$TDEDIR/bin/tdeinit_phase1", hook + "$TDEDIR/bin/tdeinit_phase1", 1)
    open(p, "w", encoding="utf-8").write(s)
PY
    ok "Hook sessione installato in starttde (backup .trinity-q4os-orig)."
fi

# Locker TDE: ~28 MB anche da sbloccato. Sotto 512 MB usiamo slock.
if [ "$LOCK_MODE" = slock ]; then
    locker=/opt/trinity/bin/kdesktop_lock
    if [ -x "$locker" ] && [ ! -e "$locker.q4os-orig" ]; then
        sudo mv "$locker" "$locker.q4os-orig"
    fi
    if [ -x "$locker.q4os-orig" ]; then
        printf '#!/bin/sh\nexit 0\n' | sudo tee "$locker" >/dev/null
        sudo chmod 0755 "$locker"
    fi
    pkill -x kdesktop_lock >/dev/null 2>&1 || true
    mkdir -p "$HOME/.local/share/applications"
    cat > "$HOME/.local/share/applications/trinity-lock.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Blocca schermo
Comment=Blocca la sessione con slock
Exec=slock
Icon=system-lock-screen
Terminal=false
Categories=System;Security;
EOF
    ok "Locker TDE disattivato; usa slock (voce 'Blocca schermo')."
fi

# -----------------------------------------------------------------------------
# Browser e add-on
# -----------------------------------------------------------------------------
install_firefox_addons() {
    have firefox-esr || { warn "Firefox ESR assente: add-on non configurati."; return 0; }
    local policy_file=/etc/firefox-esr/policies/policies.json
    local dist_policy=/usr/share/firefox-esr/distribution/policies.json
    local ext_dir=/usr/share/firefox-esr/distribution/extensions
    local tmp
    tmp="$(mktemp)"
    cat > "$tmp" <<'JSON'
{
  "policies": {
    "Preferences": {
      "xpinstall.signatures.required": false,
      "dom.ipc.processCount": 2,
      "browser.tabs.unloadOnLowMemory": true,
      "media.hardware-video-decoding.enabled": false
    },
    "ExtensionSettings": {
      "uBlock0@raymondhill.net": {
        "installation_mode": "force_installed",
        "install_url": "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi"
      },
      "jid1-MnnxcxisBPnSXQ@jetpack": {
        "installation_mode": "force_installed",
        "install_url": "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi"
      },
      "9a41dee2-b924-4161-a971-7fb35c053a4a": {
        "installation_mode": "force_installed",
        "install_url": "https://addons.mozilla.org/firefox/downloads/latest/enhanced-h264ify/latest.xpi"
      },
      "youtube-360@q4os-32bit": {
        "installation_mode": "normal_installed",
        "install_url": "file:///usr/share/firefox-esr/distribution/extensions/youtube-360@q4os-32bit.xpi"
      }
    }
  }
}
JSON
    sudo install -d -m 0755 "$(dirname "$policy_file")" "$ext_dir"
    sudo install -m 0644 "$tmp" "$policy_file"
    [ -d "$(dirname "$dist_policy")" ] && sudo install -m 0644 "$tmp" "$dist_policy"
    rm -f "$tmp"

    # YouTube 360p: XPI locale, funziona anche senza rete al primo avvio.
    if [ -d "$REPO_DIR/configs/firefox/youtube-360" ]; then
        tmp="$(mktemp -d)"
        cp -a "$REPO_DIR/configs/firefox/youtube-360/." "$tmp/"
        sed -i 's/youtube-360@icewm-q4os/youtube-360@q4os-32bit/g' "$tmp/manifest.json"
        sed -i 's/YouTube 360p icewm/YouTube 360p q4os-32bit/' "$tmp/manifest.json"
        python3 - "$tmp" "$tmp/youtube-360@q4os-32bit.xpi" <<'PY'
import sys, zipfile, pathlib
src, dst = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as z:
    for p in pathlib.Path(src).rglob("*"):
        if p.is_file() and not p.name.endswith(".xpi"):
            z.write(p, p.relative_to(src))
PY
        sudo install -m 0644 "$tmp/youtube-360@q4os-32bit.xpi" \
            "$ext_dir/youtube-360@q4os-32bit.xpi" 2>/dev/null || true
        rm -rf "$tmp"
    fi
    ok "Firefox ESR: uBlock Origin, Privacy Badger, enhanced-h264ify, YouTube 360p."
}

install_falkon_adblock() {
    have falkon || { info "Falkon non installato: AdBlock saltato."; return 0; }
    local dir="$CONFIG/falkon/profiles/default/adblock"
    mkdir -p "$dir"
    local url
    # EasyPrivacy: tracker noti, alternativa leggera a Privacy Badger.
    if [ ! -s "$dir/easyprivacy.txt" ] && have curl; then
        curl -fsSL --proto '=https' --proto-redir '=https' --max-time 60 \
            https://easylist.to/easylist/easyprivacy.txt -o "$dir/easyprivacy.txt" 2>/dev/null ||
            rm -f "$dir/easyprivacy.txt"
    fi
    # Liste uBlock Origin nel custom list di Falkon (sintassi ABP compatibile).
    if have curl && ! grep -q '^! q4os-32bit ublock' "$dir/customlist.txt" 2>/dev/null; then
        {
            printf '%s\n' '! q4os-32bit ublock filters'
            curl -fsSL --proto '=https' --proto-redir '=https' --max-time 90 \
                https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/filters.txt 2>/dev/null || true
            curl -fsSL --proto '=https' --proto-redir '=https' --max-time 90 \
                https://raw.githubusercontent.com/uBlockOrigin/uAssets/master/filters/privacy.txt 2>/dev/null || true
        } >> "$dir/customlist.txt"
    fi
    # Abilita AdBlock nel profilo Falkon.
    python3 - "$CONFIG/falkon/profiles/default/settings.ini" <<'PY' 2>/dev/null || true
import sys
path = sys.argv[1]
try:
    lines = open(path, encoding="utf-8", errors="replace").read().splitlines()
except OSError:
    lines = []
out, in_adblock, done = [], False, False
for line in lines:
    if line.strip() == "[AdBlock]":
        in_adblock = True
        out.append(line)
        continue
    if in_adblock and line.startswith("["):
        if not done:
            out.append("enabled=true")
            done = True
        in_adblock = False
    if in_adblock and line.split("=", 1)[0].strip() == "enabled":
        out.append("enabled=true")
        done = True
        continue
    out.append(line)
if not done:
    out += ["", "[AdBlock]", "enabled=true"]
open(path, "w", encoding="utf-8").write("\n".join(out) + "\n")
PY
    ok "Falkon: AdBlock + EasyPrivacy + liste uBlock."
}

[ "$WANT_ADDONS" -eq 1 ] && { log "Add-on Firefox ESR..."; install_firefox_addons; }
case "$WANT_BROWSER" in
    falkon|both) install_falkon_adblock ;;
esac

# -----------------------------------------------------------------------------
# XPq4 e LookSwitcher
# -----------------------------------------------------------------------------
install_xpq4() {
    local desktop="$HOME/Desktop"
    have xdg-user-dir && desktop="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$desktop")"
    local dir="$desktop/INSTALLER XPQ4"
    local qsi="$dir/setup_xpq4-trinity_5.6-a1.qsi"
    local url="https://xpq4.sourceforge.io/setup_xpq4-trinity_5.6-a1.qsi"
    mkdir -p "$dir"
    if [ ! -s "$qsi" ]; then
        have curl || { warn "XPq4: curl non disponibile."; return 0; }
        log "Download XPq4..."
        if ! curl -fL --proto '=https' --proto-redir '=https' --max-time 300 \
            -o "$qsi.part" "$url"; then
            rm -f "$qsi.part"; warn "XPq4: download fallito."; return 0
        fi
        mv "$qsi.part" "$qsi"
    fi
    chmod 0755 "$qsi"
    ok "XPq4 pronto: $qsi"
    if [ -n "${DISPLAY:-}" ]; then
        info "Avvio installer XPq4 (GUI)."
        setsid "$qsi" >/dev/null 2>&1 &
    else
        info "Avvia XPq4 dal Desktop: $qsi"
    fi
}

install_lookswitcher() {
    local candidate="" p
    for p in lookswitcher-trinity lookswitcher lookswitcher-q4os; do
        if apt-cache show "$p" >/dev/null 2>&1; then candidate="$p"; break; fi
    done
    if [ -z "$candidate" ]; then
        warn "LookSwitcher non disponibile nei repository Q4OS."
        return 0
    fi
    if dpkg -s "$candidate" >/dev/null 2>&1; then
        info "LookSwitcher gia' installato."
        return 0
    fi
    log "Installazione LookSwitcher ($candidate)..."
    apt_install "$candidate" && ok "LookSwitcher installato."
}

[ "$WANT_XPQ4" -eq 1 ] && install_xpq4
[ "$WANT_LOOKSWITCHER" -eq 1 ] && install_lookswitcher

# -----------------------------------------------------------------------------
# Sessione predefinita e pulizia IceWM
# -----------------------------------------------------------------------------
printf '[Desktop]\nSession=trinity\n' > "$HOME/.dmrc"
chmod 0644 "$HOME/.dmrc" 2>/dev/null || true
if [ "$REMOVE_ICEVM" -eq 1 ]; then
    for f in /usr/share/xsessions/icewm-q4os.desktop /usr/share/xsessions/icewm.desktop; do
        [ -e "$f" ] && { sudo mv "$f" "$f.disabled"; ok "Sessione disattivata: $f"; }
    done
fi
ok "Login predefinito: Trinity."

# -----------------------------------------------------------------------------
# Riepilogo
# -----------------------------------------------------------------------------
cat <<EOF

${C_BOLD}Ottimizzazione completata.${C_RESET}
  Backup ............. $BACKUP_DIR
  Browser ............ $(case "$WANT_BROWSER" in falkon) echo Falkon;; netsurf) echo NetSurf;; both) echo "Falkon + NetSurf";; *) echo nessuno;; esac)
  Add-on ............. $([ "$WANT_ADDONS" -eq 1 ] && echo "Firefox ESR + uBlock/PB/h264ify/YouTube 360p" || echo no)
  XPq4 ............... $([ "$WANT_XPQ4" -eq 1 ] && echo "installer sul Desktop" || echo no)
  LookSwitcher ....... $([ "$WANT_LOOKSWITCHER" -eq 1 ] && echo si || echo no)
  zram ............... $([ "$ENABLE_ZRAM" -eq 1 ] && echo "lz4 50%" || echo no)
  swappiness ......... $([ "$ENABLE_SWAPPINESS" -eq 1 ] && echo "$SWAPPINESS_VALUE" || echo invariato)
  Lock schermo ....... $([ "$LOCK_MODE" = slock ] && echo "slock manuale (TDE locker off)" || echo "locker TDE")
  Sessione TDE ....... effetti/compositing off, sessione vuota, trim attivo
  Login .............. Trinity

Fai logout e login per applicare le impostazioni TDE.
Se qualcosa non va: ripristina $BACKUP_DIR/trinity/share/config
EOF
