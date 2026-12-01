#!/usr/bin/env bash
# =============================================================================
#  icewm-q4os — installer completo per Q4OS / Debian
#  https://github.com/reverseloop-dev/icewm-q4os-32bit
#
#  Installa e configura:
#    IceWM + taskbar nativa + tema Nitrogen (X11, niente Wayland)
#    tre temi completi (blu, rosso tenue, verde salvia)
#    tre sfondi moderni con firma reverseloop-dev
#    menu dinamico con app preferite e help integrato
#    ottimizzazione zram / swappiness (interattiva)
#
#  Uso:
#    ./install.sh
#    ./install.sh --theme blue --yes
#    ./install.sh --theme red --no-zram --yes
#    ./install.sh --help
# =============================================================================
set -Eeuo pipefail
IFS=$'\n\t'

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXPECTED_ORIGIN="https://github.com/reverseloop-dev/icewm-q4os-32bit"
if [ -d "$REPO_DIR/.git" ] && [ "${ICEWM_Q4OS_ALLOW_UNVERIFIED:-0}" != "1" ]; then
    repo_origin="$(git -C "$REPO_DIR" remote get-url origin 2>/dev/null || true)"
    case "$repo_origin" in
        "$EXPECTED_ORIGIN"|"$EXPECTED_ORIGIN.git") ;;
        *)
            printf '[icewm-q4os] ERRORE: repository non attendibile: %s\n' "${repo_origin:-nessuno}" >&2
            printf "Atteso: %s\nPer un fork consapevole: ICEWM_Q4OS_ALLOW_UNVERIFIED=1\n" "$EXPECTED_ORIGIN" >&2
            exit 1
            ;;
    esac
fi
# shellcheck source=scripts/lib.sh
source "$REPO_DIR/scripts/lib.sh"

CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
APPDATA="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
SHARE="${XDG_DATA_HOME:-$HOME/.local/share}/icewm-q4os"
STATE="${XDG_STATE_HOME:-$HOME/.local/state}/icewm-q4os"
BIN="$HOME/.local/bin"
BACKUP_ROOT="$STATE/backups"
BACKUP_KEEP=3
BACKUP_FAILED=0
BACKUP_DIR="$BACKUP_ROOT/$(date +%Y%m%d-%H%M%S)"

THEME=""
ASSUME_YES=0
ENABLE_ZRAM=""
ENABLE_SWAPPINESS=""
ENABLE_GRUB_1S=""
ENABLE_TOUCH=""
WANT_LOOKSWITCHER=""
WANT_XPQ4=""
WANT_BROWSER=""
REMOVE_BROWSER=""
GUI_CHOICES=0
WANT_QPDFVIEW=""
WANT_FREETUBE=""
QUICK_UPDATE=""
RESTORE_REQUESTED=0
NO_RESTORE_PROMPT=0
INSTALL_OPTIONS="${ICEWM_Q4OS_OPTIONS:-/etc/icewm-q4os/install-options}"
PARAM_FLAGS=0
SWAPPINESS_VALUE=""
SKIP_APT=0
FORCE_OS=0
XKB_LAYOUT=""
WANT_SHELL=""
WANT_TERMINAL=""
WANT_SKIN=""
MINIMAL=0
PLAN_ONLY=0
RESTORE_ID=""
LIST_BACKUPS=0

usage() {
    cat <<'EOF'
icewm-q4os 32-bit — installer per Q4OS / Debian i386

Uso: ./install.sh [opzioni]

Opzioni:
  --theme NOME        Tema iniziale: blu|blue|nordic-cobalt
                      rosso|red|muted-crimson
                      verde|green|sage-emerald
  --yes               Non chiedere conferma (zram, swappiness e SDDM su TDM;
                      tema corrente o blu)
  --zram / --no-zram  Attiva o disattiva zram senza prompt
  --keyboard LAYOUT  Layout tastiera icewm/login (es. it, us, it,us)
  --touch             Installa tastiera su schermo (wvkbd) e gesti touch (lisgd)
  --no-touch          Disattiva la configurazione touchscreen
  --lookswitcher      Installa LookSwitcher, selettore temi per Trinity (solo Trinity)
  --no-lookswitcher   Non proporre/installare LookSwitcher
  --xpq4              Scarica e avvia XPq4 (tema Windows per Trinity)
  --no-xpq4           Non proporre/installare XPq4
  --browser NOME      Browser: chromium|firefox|both|none (default: chromium)
  --chromium          Scegli Chromium (web app, Chrome Web Store; piu' RAM)
  --firefox           Scegli Firefox ESR (leggero, privacy; meno RAM)
  --no-chromium       Nessun browser (compatibilità)
  --no-browser        Nessun browser
  --qpdfview          Installa qpdfview (lettore PDF leggero) senza chiedere
  --no-qpdfview       Non installare qpdfview
  --freetube          Installa FreeTube dal repo APT
  --no-freetube       Non installare FreeTube
  --quick             Aggiorna senza domande, usando le opzioni salvate
  --configure         Chiedi comunque tutti i parametri prima di aggiornare
  --terminal NOME     Terminale: xterm|terminator (default: xterm)
  --skin NOME         Tema IceWM: nitrogen|win11|win95 (default: nitrogen)
  --minimal           Solo pacchetti base, senza opzionali consigliati
  --plan, --dry-run   Mostra piano pacchetti e delta APT, senza installare
  --swappiness N      Imposta vm.swappiness a N (0-200)
  --no-swappiness     Non modificare vm.swappiness
  --grub-1s           Abbassa a 1 secondo l'attesa del menu GRUB (opt-in)
  --no-grub-1s        Lascia invariato il timeout di GRUB
  --restore [ID]      Ripristina l'ultimo backup (o quello indicato) ed esce
  --list-backups      Elenca i backup disponibili ed esce
  --no-restore        Salta la domanda sul ripristino
  --skip-apt          Non installare pacchetti (solo configurazione)
  --force-os          Procedi anche su distribuzioni non Debian/Q4OS
  -h, --help          Mostra questo aiuto

Lo script va eseguito come utente normale, non come root: usera' sudo
solo per apt e per i file di sistema. Le configurazioni esistenti vengono
salvate in ~/.local/share/icewm-q4os/backups/.
EOF
}

while [ "$#" -gt 0 ]; do
    case "$1" in
        --theme)
            [ "$#" -ge 2 ] || die "--theme richiede un valore"
            THEME="$2"; shift 2 ;;
        --theme=*) THEME="${1#*=}"; shift ;;
        --yes) ASSUME_YES=1; shift ;;
        --zram) ENABLE_ZRAM=1; shift ;;
        --no-zram) ENABLE_ZRAM=0; shift ;;
        --swappiness)
            [ "$#" -ge 2 ] || die "--swappiness richiede un numero"
            SWAPPINESS_VALUE="$2"; ENABLE_SWAPPINESS=1; shift 2 ;;
        --swappiness=*) SWAPPINESS_VALUE="${1#*=}"; ENABLE_SWAPPINESS=1; shift ;;
        --keyboard)
            [ "$#" -ge 2 ] || die "--keyboard richiede un valore"
            XKB_LAYOUT="$2"; shift 2 ;;
        --keyboard=*) XKB_LAYOUT="${1#*=}"; shift ;;
        --no-swappiness) ENABLE_SWAPPINESS=0; shift ;;
        --grub-1s) ENABLE_GRUB_1S=1; shift ;;
        --no-grub-1s) ENABLE_GRUB_1S=0; shift ;;
        --restore)
            RESTORE_REQUESTED=1
            if [ "$#" -ge 2 ] && [ "${2#-}" = "$2" ]; then
                RESTORE_ID="$2"
                shift
            fi
            shift ;;
        --restore=*) RESTORE_REQUESTED=1; RESTORE_ID="${1#*=}"; shift ;;
        --list-backups) LIST_BACKUPS=1; shift ;;
        --no-restore) RESTORE_REQUESTED=0; NO_RESTORE_PROMPT=1; shift ;;
        --touch) ENABLE_TOUCH=1; shift ;;
        --no-touch) ENABLE_TOUCH=0; shift ;;
        --lookswitcher) WANT_LOOKSWITCHER=1; shift ;;
        --no-lookswitcher) WANT_LOOKSWITCHER=0; shift ;;
        --xpq4) WANT_XPQ4=1; shift ;;
        --no-xpq4) WANT_XPQ4=0; shift ;;
        --browser)
            [ "$#" -ge 2 ] || die "--browser richiede un valore (chromium|firefox|none)"
            WANT_BROWSER="$2"; shift 2 ;;
        --browser=*) WANT_BROWSER="${1#*=}"; shift ;;
        --chromium) WANT_BROWSER=chromium; shift ;;
        --firefox|--firefox-esr) WANT_BROWSER=firefox; shift ;;
        --both-browsers) WANT_BROWSER=both; shift ;;
        --no-chromium|--no-browser) WANT_BROWSER=none; shift ;;
        --qpdfview) WANT_QPDFVIEW=1; shift ;;
        --no-qpdfview) WANT_QPDFVIEW=0; shift ;;
        --freetube) WANT_FREETUBE=1; shift ;;
        --no-freetube) WANT_FREETUBE=0; shift ;;
        --quick) QUICK_UPDATE=1; shift ;;
        --configure) QUICK_UPDATE=0; shift ;;
        --terminal)
            [ "$#" -ge 2 ] || die "--terminal richiede un valore (foot|terminator)"
            WANT_TERMINAL="$2"; shift 2 ;;
        --terminal=*) WANT_TERMINAL="${1#*=}"; shift ;;
        --skin)
            [ "$#" -ge 2 ] || die "--skin richiede un valore (nitrogen|win11|win95)"
            WANT_SKIN="$2"; shift 2 ;;
        --skin=*) WANT_SKIN="${1#*=}"; shift ;;
        --minimal) MINIMAL=1; shift ;;
        --plan|--dry-run) PLAN_ONLY=1; shift ;;
        --skip-apt) SKIP_APT=1; shift ;;
        --force-os) FORCE_OS=1; shift ;;
        -h|--help) usage; exit 0 ;;
        *) die "Opzione sconosciuta: $1 (usa --help)" ;;
    esac
done

if [ -n "$WANT_BROWSER" ]; then
    case "$WANT_BROWSER" in
        chromium|firefox|both|none) ;;
        librewolf) WANT_BROWSER=firefox; REMOVE_BROWSER=librewolf ;;
        *) die "Valore --browser non valido: $WANT_BROWSER (chromium|firefox|none)" ;;
    esac
fi

if [ -n "$WANT_TERMINAL" ]; then
    WANT_TERMINAL="${WANT_TERMINAL,,}"
    case "$WANT_TERMINAL" in
        xterm|terminator) ;;
        *) die "Valore --terminal non valido: $WANT_TERMINAL (xterm|terminator)" ;;
    esac
fi

if [ -n "$WANT_SKIN" ]; then
    WANT_SKIN="${WANT_SKIN,,}"
    case "$WANT_SKIN" in
        nitrogen) WANT_SKIN=nitrogen ;;
        win11|windows11) WANT_SKIN=win11 ;;
        win95|windows95|win95-dark) WANT_SKIN=win95 ;;
        *) die "Valore --skin non valido: $WANT_SKIN (nitrogen|win11|win95)" ;;
    esac
fi

if [ -n "$THEME$ENABLE_ZRAM$ENABLE_SWAPPINESS$ENABLE_GRUB_1S$ENABLE_TOUCH$WANT_LOOKSWITCHER$WANT_XPQ4$WANT_TERMINAL$WANT_SKIN$XKB_LAYOUT$WANT_BROWSER$WANT_QPDFVIEW$WANT_FREETUBE$SWAPPINESS_VALUE" ] ||
    [ "$MINIMAL" -eq 1 ]; then
    PARAM_FLAGS=1
fi

# -----------------------------------------------------------------------------
# Backup e ripristino
#   * un solo backup: la cartella piu' recente in $STATE/backups; le vecchie
#     vengono rimosse alla prima copia, cosi' gli aggiornamenti non gonfiano
#     il disco;
#   * manifest.tsv elenca ogni voce (tipo, percorso nel backup, percorso
#     originale): servono tutti i file toccati, non solo ~/.config;
#   * --restore (o la prima domanda, default No) rimette a posto l'ultimo
#     backup e termina senza installare nulla.
# -----------------------------------------------------------------------------
backup_manifest() { printf '%s\n' "$BACKUP_DIR/manifest.tsv"; }

backup_is_complete() {
    local dir="$1"
    [ -f "$dir/.inprogress" ] && return 1
    [ -f "$dir/.complete" ] && return 0
    [ -f "$dir/manifest.tsv" ] && return 0
    # Backup molto vecchi, senza manifest: riconosciuti dalla struttura.
    [ -d "$dir/config" ] || [ -d "$dir/system" ]
}

latest_backup() {
    [ -d "$BACKUP_ROOT" ] || return 1
    local entry name=""
    while IFS= read -r entry; do
        if backup_is_complete "$entry"; then
            name="$(basename "$entry")"
        fi
    done < <(find "$BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)
    [ -n "$name" ] && printf '%s\n' "$name"
}

prune_backups() {
    local entry name keep="$BACKUP_KEEP"
    local -a complete=()
    [ -d "$BACKUP_ROOT" ] || return 0
    while IFS= read -r entry; do
        backup_is_complete "$entry" && complete+=("$(basename "$entry")")
    done < <(find "$BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)
    local count="${#complete[@]}"
    local remove_count=$((count - keep))
    [ "$remove_count" -gt 0 ] || return 0
    for ((i = 0; i < remove_count; i++)); do
        name="${complete[$i]}"
        entry="$BACKUP_ROOT/$name"
        [ "$name" = "$(basename "$BACKUP_DIR")" ] && continue
        rm -rf "$entry" 2>/dev/null || sudo rm -rf "$entry" 2>/dev/null || true
        info "Backup vecchio rimosso: $name"
    done
}

backup_ensure() {
    [ -d "$BACKUP_DIR" ] && [ -f "$(backup_manifest)" ] && return 0
    mkdir -p "$BACKUP_DIR"
    touch "$BACKUP_DIR/.inprogress"
    printf '# tipo\tpercorso_backup\tpercorso_originale\n' >"$(backup_manifest)"
}

backup_finalize() {
    [ -d "$BACKUP_DIR" ] && [ -f "$(backup_manifest)" ] || return 0
    if [ "$BACKUP_FAILED" -eq 1 ]; then
        warn "Backup incompleto: non verrà usato per il ripristino automatico."
        return 0
    fi
    printf '%s\n' "$(date -Iseconds)" >"$BACKUP_DIR/.complete"
    rm -f "$BACKUP_DIR/.inprogress" 2>/dev/null || true
    prune_backups
}

list_backups() {
    local dir name status size
    [ -d "$BACKUP_ROOT" ] || {
        printf 'Nessun backup in %s\n' "$BACKUP_ROOT"
        return 1
    }
    while IFS= read -r dir; do
        name="$(basename "$dir")"
        if [ -f "$dir/.complete" ]; then
            status="completo"
        elif [ ! -f "$dir/.inprogress" ] &&
            { [ -f "$dir/manifest.tsv" ] || [ -d "$dir/config" ] || [ -d "$dir/system" ]; }; then
            status="legacy"
        else
            status="incompleto"
        fi
        size="$(du -sh "$dir" 2>/dev/null | cut -f1 || true)"
        printf '%-20s %-11s %s\n' "$name" "$status" "${size:-?}"
    done < <(find "$BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d | sort)
}

backup_record() {
    printf '%s\t%s\t%s\n' "$1" "$2" "$3" >>"$(backup_manifest)"
}

# Copia una voce dell'utente (file o cartella) e la registra nel manifest.
backup_tree() {
    local path="$1" rel="$2" kind="file"
    [ -e "$path" ] || return 0
    backup_ensure
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    [ -d "$path" ] && kind="dir"
    if cp -a "$path" "$BACKUP_DIR/$rel"; then
        backup_record "$kind" "$rel" "$path"
        info "Backup: $path -> $BACKUP_DIR/$rel"
    else
        BACKUP_FAILED=1
        warn "Backup non riuscito: $path"
    fi
}

# Copia un file di sistema (serve sudo per leggerlo, la copia resta dell'utente).
backup_file() {
    local src="$1" rel="$2"
    [ -e "$src" ] || return 0
    backup_ensure
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    if sudo cat "$src" 2>/dev/null | tee "$BACKUP_DIR/$rel" >/dev/null &&
        [ -e "$BACKUP_DIR/$rel" ]; then
        backup_record file "$rel" "$src"
        info "Backup: $src -> $BACKUP_DIR/$rel"
    else
        BACKUP_FAILED=1
        rm -f "$BACKUP_DIR/$rel" 2>/dev/null || true
        warn "Backup non riuscito: $src"
    fi
}

restore_copy() {
    local kind="$1" src="$2" target="$3"
    [ -e "$src" ] || return 0
    case "$target" in
        /etc/*|/usr/*|/var/lib/sddm/*)
            if [ "$kind" = "dir" ]; then
                sudo rm -rf "$target" && sudo cp -a "$src" "$target"
            else
                sudo install -D -m 0644 "$src" "$target"
            fi
            ;;
        *)
            if [ "$kind" = "dir" ]; then
                rm -rf "$target" && cp -a "$src" "$target"
            else
                install -D -m 0644 "$src" "$target"
            fi
            ;;
    esac
}

# Backup delle versioni precedenti (senza manifest): mappa i nomi noti.
legacy_backup_target() {
    case "$1" in
        config/icewm-home/*) printf '%s/.icewm/%s\n' "$HOME" "${1#config/icewm-home/}" ;;
        config/*) printf '%s/%s\n' "$CONFIG" "${1#config/}" ;;
        system/grub.default) printf '/etc/default/grub\n' ;;
        system/keyboard) printf '/etc/default/keyboard\n' ;;
        system/zramswap) printf '/etc/default/zramswap\n' ;;
        system/99-icewm-performance.conf) printf '/etc/sysctl.d/99-icewm-performance.conf\n' ;;
        system/keyd-default.conf) printf '/etc/keyd/default.conf\n' ;;
        system/zz-icewm-q4os-chromium) printf '/etc/chromium.d/zz-icewm-q4os-chromium\n' ;;
        system/icewm-q4os-extensions.json) printf '/etc/chromium/policies/managed/icewm-q4os-extensions.json\n' ;;
        system/firefox-esr-distribution-policies.json) printf '/etc/firefox-esr/policies/policies.json\n' ;;
        *) return 1 ;;
    esac
}

restore_target_allowed() {
    local target="$1"
    case "$target" in
        *..*) return 1 ;;
        "$CONFIG"/*|"$APPDATA"/*|"$HOME/.icewm"/*) return 0 ;;
        /etc/default/grub|/etc/default/keyboard|/etc/default/zramswap|\
        /etc/sysctl.d/99-icewm-performance.conf|/etc/keyd/default.conf|\
        /etc/chromium.d/zz-icewm-q4os|\
        /etc/chromium/policies/managed/icewm-q4os-extensions.json|\
        /etc/firefox-esr/policies/policies.json)
            return 0 ;;
    esac
    return 1
}

restore_backup() {
    local name="${1:-}" dir manifest kind rel target restored=0 entry sub
    [ -n "$name" ] || name="$(latest_backup || true)"
    case "$name" in
        ""|*/*|*..*) warn "Backup non valido: ${name:-nessuno}"; return 1 ;;
    esac
    if [ ! -d "$BACKUP_ROOT/$name" ]; then
        warn "Backup non trovato: $name"
        return 1
    fi
    if ! backup_is_complete "$BACKUP_ROOT/$name"; then
        warn "Backup incompleto o interrotto: $name (ripristino rifiutato)."
        return 1
    fi
    dir="$BACKUP_ROOT/$name"
    manifest="$dir/manifest.tsv"
    info "Ripristino dal backup: $dir"
    if [ -r "$manifest" ]; then
        while IFS=$'\t' read -r kind rel target; do
            case "$kind" in dir|file) ;; *) continue ;; esac
            [ -n "${rel:-}" ] && [ -n "${target:-}" ] || continue
            case "$rel" in
                ""|/*|*..*) warn "Percorso non valido nel manifest: $rel"; continue ;;
            esac
            if ! restore_target_allowed "$target"; then
                warn "Destinazione non consentita nel manifest: $target"
                continue
            fi
            if restore_copy "$kind" "$dir/$rel" "$target"; then
                restored=$((restored + 1))
            else
                warn "Ripristino non riuscito: $target"
            fi
        done <"$manifest"
    else
        for entry in "$dir"/*; do
            [ -e "$entry" ] || continue
            case "$(basename "$entry")" in
                config)
                    for sub in "$entry"/*; do
                        [ -e "$sub" ] || continue
                        if [ "$(basename "$sub")" = "applications" ]; then
                            for rel in "$sub"/*; do
                                [ -e "$rel" ] || continue
                                if restore_copy file "$rel" "$APPDATA/$(basename "$rel")"; then
                                    restored=$((restored + 1))
                                fi
                            done
                        elif restore_copy dir "$sub" "$CONFIG/$(basename "$sub")"; then
                            restored=$((restored + 1))
                        fi
                    done
                    ;;
                system)
                    for rel in "$entry"/*; do
                        [ -f "$rel" ] || continue
                        target="$(legacy_backup_target "system/$(basename "$rel")")" || continue
                        if restore_copy file "$rel" "$target"; then
                            restored=$((restored + 1))
                        fi
                    done
                    ;;
            esac
        done
    fi
    if [ "$restored" -eq 0 ]; then
        warn "Nessun file ripristinato da $dir."
        return 1
    fi
    ok "Ripristinate $restored voci dal backup $name."
    info "Esci e rientra nella sessione per applicare la configurazione ripristinata."
    return 0
}

restore_latest_backup() {
    restore_backup "${RESTORE_ID:-}"
}

option_value() {
    [ -r "$INSTALL_OPTIONS" ] || return 1
    local value
    value="$(sed -n "s/^$1=//p" "$INSTALL_OPTIONS" | head -n1)"
    [ -n "$value" ] && printf '%s' "$value"
}

load_saved_options() {
    [ -r "$INSTALL_OPTIONS" ] || return 1
    local value

    value="$(option_value SHELL || true)"
    case "$value" in waybar|noctalia) WANT_SHELL="$value" ;; esac
    value="$(option_value TERMINAL || true)"
    case "$value" in foot|terminator) WANT_TERMINAL="$value" ;; esac
    value="$(option_value MINIMAL || true)"
    case "$value" in 0|1) MINIMAL="$value" ;; esac
    value="$(option_value TOUCH || true)"
    case "$value" in 0|1) ENABLE_TOUCH="$value" ;; esac
    value="$(option_value LOOKSWITCHER || true)"
    case "$value" in 0|1) WANT_LOOKSWITCHER="$value" ;; esac
    value="$(option_value XPQ4 || true)"
    case "$value" in 0|1) WANT_XPQ4="$value" ;; esac
    value="$(option_value ZRAM || true)"
    case "$value" in 0|1) ENABLE_ZRAM="$value" ;; esac
    value="$(option_value SWAPPINESS_ENABLED || true)"
    case "$value" in 0|1) ENABLE_SWAPPINESS="$value" ;; esac
    value="$(option_value SWAPPINESS_VALUE || true)"
    [ -n "$value" ] && SWAPPINESS_VALUE="$value"
    value="$(option_value GRUB_TIMEOUT || true)"
    case "$value" in 0|1) ENABLE_GRUB_1S="$value" ;; esac
    value="$(option_value THEME || true)"
    case "$value" in
        nordic-cobalt|muted-crimson|sage-emerald)
            # Il tema vivo in ~/.config/icewm/theme ha priorità: le opzioni
            # salvate non devono riportare il tema indietro (bug 1.28.4:
            # ogni aggiornamento veloce tornava a Nordic Cobalt).
            if [ ! -s "$CONFIG/icewm/theme-name" ]; then THEME="$value"; fi
            ;;
    esac
    value="$(option_value SKIN || true)"
    case "$value" in
        nitrogen) WANT_SKIN=nitrogen ;;
        win11|windows11) WANT_SKIN=win11 ;;
        win95|windows95|win95-dark) WANT_SKIN=win95 ;;
    esac
    value="$(option_value KEYBOARD || true)"
    if [[ "$value" =~ ^[a-z]{2}(-[a-zA-Z0-9]+)?(,[a-z]{2}(-[a-zA-Z0-9]+)?)*$ ]]; then
        XKB_LAYOUT="$value"
    fi
    value="$(option_value BROWSER || true)"
    case "$value" in
        chromium|firefox|both|none) WANT_BROWSER="$value" ;;
        librewolf) WANT_BROWSER=firefox; REMOVE_BROWSER=librewolf ;;
    esac
    if [ -z "$WANT_BROWSER" ]; then
        # Migrazione dalle vecchie opzioni: CHROMIUM=1/0.
        value="$(option_value CHROMIUM || true)"
        case "$value" in
            1) WANT_BROWSER=chromium ;;
            0) WANT_BROWSER=none ;;
        esac
    fi
    value="$(option_value QPDFVIEW || true)"
    case "$value" in 0|1) WANT_QPDFVIEW="$value" ;; esac
    value="$(option_value FREETUBE || true)"
    case "$value" in 0|1) WANT_FREETUBE="$value" ;; esac
    return 0
}

grub_update_cmd() {
    if command -v update-grub >/dev/null 2>&1; then
        command -v update-grub
    elif [ -x /usr/sbin/update-grub ]; then
        printf '/usr/sbin/update-grub\n'
    elif [ -x /sbin/update-grub ]; then
        printf '/sbin/update-grub\n'
    fi
}

if [ "$LIST_BACKUPS" -eq 1 ]; then
    list_backups
    exit 0
fi

# Ripristino: prima domanda dello script, default No. Solo se esiste un backup
# e non si e' chiesto --restore/--no-restore o --yes.
if [ "$RESTORE_REQUESTED" -eq 0 ] && [ "$NO_RESTORE_PROMPT" -eq 0 ] &&
    [ "$PLAN_ONLY" -eq 0 ] && [ "$ASSUME_YES" -eq 0 ] && [ "$PARAM_FLAGS" -eq 0 ] && [ -r /dev/tty ] &&
    [ -n "$(latest_backup || true)" ]; then
    note "C'è un backup della configurazione precedente in $BACKUP_ROOT."
    note "Ripristinarlo annulla le modifiche dell'ultimo aggiornamento."
    note "Backup: ./install.sh --list-backups · scelta: --restore ID"
    if ask_yes_no "Ripristinare la configurazione dall'ultimo backup?" no; then
        RESTORE_REQUESTED=1
    fi
fi
if [ "$RESTORE_REQUESTED" -eq 1 ]; then
    if restore_latest_backup; then
        exit 0
    fi
    die "Ripristino non riuscito: nessun file modificato."
fi

# Prima domanda dell'aggiornamento: modificare i parametri o usare quelli
# salvati (nessuna domanda, solo password sudo). Su prima installazione non
# esiste il file opzioni e si procede con la configurazione normale.
if [ "$ASSUME_YES" -eq 0 ] && [ -z "$QUICK_UPDATE" ] && [ "$PARAM_FLAGS" -eq 0 ] &&
    [ "$PLAN_ONLY" -eq 0 ] && [ -r "$INSTALL_OPTIONS" ] && [ -r /dev/tty ]; then
    quick_gui=""
    if [ "${ICEWM_Q4OS_NO_GUI:-0}" != "1" ]; then
        quick_gui="$(gui_quick_prompt 2>/dev/null)" || true
    fi
    quick_grub="$(printf '%s\n' "$quick_gui" | sed -n 's/^GRUB=//p' | head -n1)"
    case "$quick_gui" in
        QUICK=1*) QUICK_UPDATE=1 ;;
        QUICK=0*) QUICK_UPDATE=0 ;;
        *)
            note "Sì: riapri le scelte. No: usa le opzioni salvate e aggiorna subito."
            if ask_yes_no "Vuoi modificare i parametri prima di aggiornare? (No = usa le opzioni salvate e aggiorna subito)" no; then
                QUICK_UPDATE=0
            else
                QUICK_UPDATE=1
            fi
            ;;
    esac
fi
if [ "$QUICK_UPDATE" = "1" ]; then
    if load_saved_options; then
        ASSUME_YES=1
        info "Aggiornamento rapido: uso le opzioni salvate, nessuna domanda."
    else
        warn "Nessuna configurazione salvata: procedo con le domande."
        QUICK_UPDATE=0
    fi
elif [ "$QUICK_UPDATE" = "0" ]; then
    info "Modalità configurazione: tutte le domande verranno proposte."
fi
case "${quick_grub:-}" in
    0|1) ENABLE_GRUB_1S="$quick_grub" ;;
esac

# Conserva il terminale già scelto anche quando si riapre il wizard o si usa
# --yes su un'installazione esistente.
if [ -z "$WANT_TERMINAL" ]; then
    if [ -r "$CONFIG/icewm/terminal" ]; then
        WANT_TERMINAL="$(tr -d '[:space:]' < "$CONFIG/icewm/terminal")"
    elif [ -r "$INSTALL_OPTIONS" ]; then
        WANT_TERMINAL="$(option_value TERMINAL || true)"
    fi
    case "$WANT_TERMINAL" in
        foot|terminator) ;;
        *) WANT_TERMINAL="" ;;
    esac
fi

normalize_theme() {
    case "${1,,}" in
        blue|blu|nordic|nordic-cobalt) printf 'nordic-cobalt' ;;
        red|rosso|muted|muted-crimson|crimson) printf 'muted-crimson' ;;
        green|verde|sage|sage-emerald|emerald) printf 'sage-emerald' ;;
        *) return 1 ;;
    esac
}

theme_label() {
    case "$1" in
        nordic-cobalt) printf 'Blu — Nordic Cobalt' ;;
        muted-crimson) printf 'Rosso tenue — Muted Crimson' ;;
        sage-emerald) printf 'Verde salvia — Sage Emerald' ;;
        *) printf '%s' "$1" ;;
    esac
}

skin_dir() {
    case "$1" in
        win11) printf 'Windows11' ;;
        win95) printf 'win95-dark' ;;
        *) printf 'Nitrogen' ;;
    esac
}

skin_label() {
    case "$1" in
        win11) printf 'Windows 11 (flat)' ;;
        win95) printf 'Windows 95 scuro (win95-dark)' ;;
        *) printf 'Nitrogen (Oxygen)' ;;
    esac
}

browser_label() {
    case "$1" in
        chromium) printf 'Chromium' ;;
        firefox) printf 'Firefox ESR' ;;
        both) printf 'Chromium + Firefox ESR' ;;
        *) printf 'nessuno' ;;
    esac
}

# Chiede il wizard GTK3. Restituisce 0 con le scelte, 1 se annullato,
# 2 se GTK/display non disponibile (in quel caso si usa la shell).
run_install_wizard() {
    [ -n "${WAYLAND_DISPLAY:-}${DISPLAY:-}" ] || return 2
    command -v python3 >/dev/null 2>&1 || return 2
    [ -x "$REPO_DIR/scripts/icewm-install-wizard" ] || return 2

    local theme_default="${THEME:-}"
    if [ -z "$theme_default" ] && [ -r "$CONFIG/icewm/theme-name" ]; then
        theme_default="$(tr -d '[:space:]' < "$CONFIG/icewm/theme-name")"
    fi
    [ -n "$theme_default" ] || theme_default="nordic-cobalt"

    local touch_now=0
    [ -n "$("$REPO_DIR/scripts/icewm-touchscreen" 2>/dev/null | tr -d '[:space:]' || true)" ] &&
        touch_now=1
    local chromium_here=0 firefox_here=0
    if have chromium || have chromium-browser; then chromium_here=1; fi
    if have firefox-esr; then firefox_here=1; fi

    local browser_default="${WANT_BROWSER:-}"
    if [ -z "$browser_default" ]; then
        if [ "$chromium_here" -eq 0 ] && [ "$firefox_here" -eq 1 ]; then
            browser_default="firefox"
        else
            browser_default="chromium"
        fi
    fi
    local shell_default="waybar"
    local terminal_default="${WANT_TERMINAL:-xterm}"
    local look_default="${WANT_LOOKSWITCHER:-0}"
    local grub_available=0
    if [ -r /etc/default/grub ] && [ -n "$(grub_update_cmd)" ]; then
        grub_available=1
    fi
    local trinity_here=0
    if command -v starttde >/dev/null 2>&1 || [ -d /etc/trinity ] ||
        dpkg -s tdebase-trinity >/dev/null 2>&1; then
        trinity_here=1
    fi

    python3 "$REPO_DIR/scripts/icewm-install-wizard" \
        --theme "$theme_default" --themes-dir "$REPO_DIR/configs/themes" \
        --keyboard "${XKB_LAYOUT:-$DETECTED_LAYOUT}" \
        --browser "$browser_default" --shell "$shell_default" \
        --terminal "$terminal_default" \
        --zram 1 --swappiness 1 --touch "$touch_now" \
        --grub "${ENABLE_GRUB_1S:-0}" --grub-available "$grub_available" \
        --lookswitcher "$look_default" --lookswitcher-available "$trinity_here" \
        --xpq4 "${WANT_XPQ4:-0}" --xpq4-available "$trinity_here" \
        --qpdfview 1 --freetube 0 \
        --sddm 0 --sddm-available 0 \
        --chromium-installed "$chromium_here" --firefox-installed "$firefox_here"
}

apply_wizard_output() {
    local key value
    while IFS='=' read -r key value; do
        case "$key" in
            BROWSER) case "$value" in chromium|firefox|both|none) WANT_BROWSER="$value" ;; esac ;;
            REMOVE_BROWSER) case "$value" in chromium|firefox) REMOVE_BROWSER="$value" ;; esac ;;
            SHELL) WANT_SHELL=icewm ;;
            TERMINAL) case "$value" in xterm|terminator) WANT_TERMINAL="$value" ;; esac ;;
            ZRAM) case "$value" in 0|1) ENABLE_ZRAM="$value" ;; esac ;;
            SWAPPINESS) case "$value" in 0|1) ENABLE_SWAPPINESS="$value" ;; esac ;;
            GRUB) case "$value" in 0|1) ENABLE_GRUB_1S="$value" ;; esac ;;
            TOUCH) case "$value" in 0|1) ENABLE_TOUCH="$value" ;; esac ;;
            LOOKSWITCHER) case "$value" in 0|1) WANT_LOOKSWITCHER="$value" ;; esac ;;
            XPQ4) case "$value" in 0|1) WANT_XPQ4="$value" ;; esac ;;
            QPDFVIEW) case "$value" in 0|1) WANT_QPDFVIEW="$value" ;; esac ;;
            FREETUBE) case "$value" in 0|1) WANT_FREETUBE="$value" ;; esac ;;
            THEME) THEME="$value" ;;
            KEYBOARD) XKB_LAYOUT="$value" ;;
        esac
    done <<< "$1"
}

gui_quick_prompt() {
    [ -n "${WAYLAND_DISPLAY:-}${DISPLAY:-}" ] || return 2
    command -v python3 >/dev/null 2>&1 || return 2
    [ -x "$REPO_DIR/scripts/icewm-install-wizard" ] || return 2
    local quick_theme="nordic-cobalt"
    if [ -r "$CONFIG/icewm/theme-name" ]; then
        quick_theme="$(tr -d '[:space:]' < "$CONFIG/icewm/theme-name" || true)"
    fi
    case "$quick_theme" in
        nordic-cobalt|muted-crimson|sage-emerald) ;;
        *) quick_theme="nordic-cobalt" ;;
    esac
    local grub_available=0
    if [ -r /etc/default/grub ] && [ -n "$(grub_update_cmd)" ]; then
        grub_available=1
    fi
    python3 "$REPO_DIR/scripts/icewm-install-wizard" --quick-prompt \
        --theme "$quick_theme" --themes-dir "$REPO_DIR/configs/themes" \
        --grub "${ENABLE_GRUB_1S:-0}" --grub-available "$grub_available"
}

# -----------------------------------------------------------------------------
# Controlli preliminari
# -----------------------------------------------------------------------------
if [ "$(id -u)" -eq 0 ] && [ "${ICEWM_Q4OS_ALLOW_ROOT:-0}" != "1" ]; then
    die "Non eseguire lo script come root. Usa un utente normale: verra' usato sudo."
fi
if [ "$(id -u)" -eq 0 ]; then
    warn "Esecuzione root forzata da ICEWM_Q4OS_ALLOW_ROOT=1 (solo test/container)."
fi

if ! command -v sudo >/dev/null 2>&1; then
    die "sudo non trovato. Installalo o esegui lo script da un utente amministratore."
fi

if ! command -v apt-get >/dev/null 2>&1; then
    [ "$FORCE_OS" -eq 1 ] || die "apt-get non trovato: questo installer richiede Q4OS/Debian."
fi

OS_ID=""; OS_LIKE=""; OS_NAME="sconosciuto"
if [ -r /etc/os-release ]; then
    # shellcheck disable=SC1091
    . /etc/os-release
    OS_ID="${ID:-}"; OS_LIKE="${ID_LIKE:-}"; OS_NAME="${PRETTY_NAME:-$OS_ID}"
fi

case " $OS_ID $OS_LIKE " in
    *debian*|*q4os*|*ubuntu*)
        ok "Sistema rilevato: $OS_NAME"
        ;;
    *)
        if [ "$FORCE_OS" -eq 1 ]; then
            warn "Sistema non Debian/Q4OS ($OS_NAME): proseguo per richiesta (--force-os)."
        else
            die "Sistema non supportato ($OS_NAME). Q4OS/Debian richiesto (usa --force-os per forzare)."
        fi
        ;;
esac

# Target: Q4OS / Debian 32-bit (i386), anche su Compaq Presario 700 (254 MB).
ARCH="$(dpkg --print-architecture 2>/dev/null || uname -m)"
IS_I386=0
[ "$ARCH" = "i386" ] && IS_I386=1
if [ "$IS_I386" -eq 1 ]; then
    ok "Architettura: i386 (32-bit)"
else
    warn "Architettura rilevata: $ARCH. Il target è 32-bit/i386: procedo solo per test."
fi
MEM_TOTAL_KB="${ICEWM_Q4OS_MEM_TOTAL_KB:-$(awk '/^MemTotal:/ {print $2; exit}' /proc/meminfo 2>/dev/null || echo 0)}"
LOW_RAM=0
[ "${MEM_TOTAL_KB:-0}" -lt 512000 ] && LOW_RAM=1
if [ "$LOW_RAM" -eq 1 ]; then
    warn "RAM rilevata: $((MEM_TOTAL_KB / 1024)) MB. Profilo minimo per PC con poca RAM."
    if [ "$MINIMAL" -eq 0 ] && [ "${ICEWM_Q4OS_FORCE_FULL:-0}" != "1" ]; then
        MINIMAL=1
        info "Attivato automaticamente --minimal per RAM < 500 MB (override: ICEWM_Q4OS_FORCE_FULL=1)."
    fi
fi

DM_NAME=""
if [ -e /etc/systemd/system/display-manager.service ]; then
    DM_NAME="$(basename "$(readlink -f /etc/systemd/system/display-manager.service)" .service)"
elif [ -r /etc/X11/default-display-manager ]; then
    DM_NAME="$(basename "$(cat /etc/X11/default-display-manager 2>/dev/null)" )"
fi

detect_xkb_layout() {
    local layout=""
    if [ -r /etc/default/keyboard ]; then
        layout="$(sed -n 's/^XKBLAYOUT="\?\([^" ]*\)"\?.*/\1/p' /etc/default/keyboard | head -n1)"
    fi
    if [ -z "$layout" ] && command -v localectl >/dev/null 2>&1; then
        layout="$(localectl status 2>/dev/null | sed -n 's/.*X11 Layout: *//p' | head -n1)"
    fi
    if [ -z "$layout" ] || [ "$layout" = "us" ]; then
        case "${LANG:-}${LC_ALL:-}" in
            it*) layout="it" ;;
            *) [ -z "$layout" ] && layout="us" ;;
        esac
    fi
    printf '%s' "$layout"
}

DETECTED_LAYOUT="$(detect_xkb_layout)"
DETECTED_LAYOUT="${DETECTED_LAYOUT:-us}"

if [ -n "$XKB_LAYOUT" ]; then
    XKB_LAYOUT="${XKB_LAYOUT,,}"
fi


if [ -r "$CONFIG/icewm/theme-name" ]; then
    current_theme="$(tr -d '[:space:]' < "$CONFIG/icewm/theme-name")"
    case "$current_theme" in
        nordic-cobalt|muted-crimson|sage-emerald)
            [ -z "$THEME" ] && THEME="$current_theme" ;;
    esac
fi

if [ ! -d /dev/dri ]; then
    warn "/dev/dri non trovato: verifica il driver Xorg/GPU."
fi
if [ -n "${XDG_SESSION_TYPE:-}" ]; then
    info "Sessione corrente: $XDG_SESSION_TYPE (IceWM è una sessione X11 separata)."
fi

if [ -n "$THEME" ]; then
    THEME="$(normalize_theme "$THEME")" || die "Tema non valido: $THEME (blu, rosso, verde)"
fi

if [ -n "$SWAPPINESS_VALUE" ]; then
    [[ "$SWAPPINESS_VALUE" =~ ^[0-9]+$ ]] || die "--swappiness richiede un numero tra 0 e 200"
    SWAPPINESS_VALUE=$((10#$SWAPPINESS_VALUE))
    if [ "$SWAPPINESS_VALUE" -lt 0 ] || [ "$SWAPPINESS_VALUE" -gt 200 ]; then
        die "--swappiness deve essere tra 0 e 200"
    fi
fi

printf '\n%s%s icewm-q4os 32-bit %s\n' "$C_BOLD" "$C_CYAN" "$C_RESET"
printf '%sDesktop IceWM X11 per Q4OS / Debian i386%s\n' "$C_DIM" "$C_RESET"
printf '%sreverseloop-dev · https://github.com/reverseloop-dev/icewm-q4os-32bit%s\n\n' "$C_DIM" "$C_RESET"

if [ "$ASSUME_YES" -eq 0 ] && [ "$QUICK_UPDATE" != "1" ] && [ "$PARAM_FLAGS" -eq 0 ] &&
    [ "$PLAN_ONLY" -eq 0 ] && [ "${ICEWM_Q4OS_NO_GUI:-0}" != "1" ] && [ -r /dev/tty ]; then
    if wizard_out="$(run_install_wizard)"; then
        wizard_rc=0
    else
        wizard_rc=$?
    fi
    if [ "$wizard_rc" -eq 0 ] && [ -n "$wizard_out" ]; then
        apply_wizard_output "$wizard_out"
        GUI_CHOICES=1
        info "Scelte della finestra acquisite."
    elif [ "$wizard_rc" -eq 1 ]; then
        die "Installazione annullata dalla finestra di scelta."
    else
        warn "GUI non disponibile: proseguo con le domande nella shell."
    fi
fi

# FreeTube: nessun pacchetto ufficiale i386. Disabilitato su 32-bit.
if [ "$IS_I386" -eq 1 ] && [ "$WANT_FREETUBE" = "1" ]; then
    warn "FreeTube non offre pacchetti i386: opzione disattivata."
    WANT_FREETUBE=0
fi
if [ "$IS_I386" -eq 1 ]; then
    WANT_FREETUBE=0
    info "FreeTube: non disponibile su i386; browser e app normali restano disponibili."
elif [ -z "$WANT_FREETUBE" ]; then
    if [ "$SKIP_APT" -eq 1 ]; then
        WANT_FREETUBE=0
    elif [ "$QUICK_UPDATE" = "1" ]; then
        WANT_FREETUBE=0
    elif [ "$MINIMAL" -eq 1 ]; then
        WANT_FREETUBE=0
    elif [ "$ASSUME_YES" -eq 1 ]; then
        WANT_FREETUBE=1
    else
        note "FreeTube è un client YouTube open source con interfaccia grafica."
        note "Usa un repository APT dedicato (GHaaAPT): circa 100 MB e un minuto."
        note "Niente Flatpak, niente Flathub; aggiornamenti con apt."
        if ask_yes_no "Installare FreeTube?" yes; then
            WANT_FREETUBE=1
        else
            WANT_FREETUBE=0
        fi
    fi
fi

if [ -z "$XKB_LAYOUT" ]; then
    if [ "$ASSUME_YES" -eq 1 ] || [ ! -r /dev/tty ]; then
        XKB_LAYOUT="$DETECTED_LAYOUT"
    else
        note "Layout per la sessione IceWM e per il login: it, us oppure it,us."
        XKB_LAYOUT="$(ask_input "Layout tastiera (it, us, it,us)" "$DETECTED_LAYOUT" '^[a-z]{2}(-[a-zA-Z0-9]+)?(,[a-z]{2}(-[a-zA-Z0-9]+)?)*$')"
        XKB_LAYOUT="${XKB_LAYOUT,,}"
    fi
fi
if ! [[ "$XKB_LAYOUT" =~ ^[a-z]{2}(-[a-zA-Z0-9]+)?(,[a-z]{2}(-[a-zA-Z0-9]+)?)*$ ]]; then
    die "Layout tastiera non valido: $XKB_LAYOUT (esempi: it, us, it,us)"
fi
XKB_PRIMARY="${XKB_LAYOUT%%,*}"
if [[ "$XKB_LAYOUT" == *","* ]]; then
    XKB_OPTIONS="grp:alt_shift_toggle"
else
    XKB_OPTIONS=""
fi


# -----------------------------------------------------------------------------
# Scelte prestazioni
# -----------------------------------------------------------------------------
if [ -z "$ENABLE_ZRAM" ]; then
    if [ "$ASSUME_YES" -eq 1 ]; then
        ENABLE_ZRAM=1
    else
        note "zram comprime parte della RAM: più reattività su PC con poca memoria."
        if ask_yes_no "Attivare zram (RAM compressa zstd, 50%) per un sistema piu' reattivo?" yes; then
            ENABLE_ZRAM=1
        else
            ENABLE_ZRAM=0
        fi
    fi
fi

if [ -z "$ENABLE_SWAPPINESS" ]; then
    if [ "$ASSUME_YES" -eq 1 ]; then
        ENABLE_SWAPPINESS=1
    else
        note "swappiness regola quanto il sistema usa lo swap; con zram conviene 100."
        if ask_yes_no "Configurare vm.swappiness e vfs_cache_pressure in modo persistente?" yes; then
            ENABLE_SWAPPINESS=1
        else
            ENABLE_SWAPPINESS=0
        fi
    fi
fi

if [ "$ENABLE_ZRAM" -eq 1 ]; then
    info "zram: zstd, 50% della RAM, priorita' 100. La RAM compressa evita I/O su disco."
    if [ -z "$SWAPPINESS_VALUE" ]; then
        SWAPPINESS_VALUE=100
    fi
    info "Con zram conviene vm.swappiness=100: lo swap e' in RAM compressa, quindi veloce."
else
    if [ -z "$SWAPPINESS_VALUE" ] && [ "$ENABLE_SWAPPINESS" -eq 1 ]; then
        SWAPPINESS_VALUE=10
    fi
    info "zram restera' installato e configurato ma disattivato; potrai accenderlo dal menu ZRAM."
    [ "$ENABLE_SWAPPINESS" -eq 1 ] && info "Senza zram: vm.swappiness=10 evita swap su disco prematuri."
fi
info "vm.vfs_cache_pressure=50 mantiene in cache inode/dentry e riduce il lavoro del disco."

# GRUB: domanda opt-in (default No). Chi non ha GRUB o non vuole modifiche non
# viene toccato; in caso affermativo il timeout scende a 1 secondo con backup.
if [ -z "$ENABLE_GRUB_1S" ]; then
    if [ "$ASSUME_YES" -eq 1 ]; then
        ENABLE_GRUB_1S=0
    elif [ -r /etc/default/grub ] && [ -n "$(grub_update_cmd)" ]; then
        note "GRUB: 1 secondo di attesa prima dell'avvio (menu ancora raggiungibile con Esc)."
        if ask_yes_no "Abbassare a 1 secondo l'attesa della schermata GRUB in avvio?" no; then
            ENABLE_GRUB_1S=1
        else
            ENABLE_GRUB_1S=0
        fi
    else
        ENABLE_GRUB_1S=0
        info "GRUB non rilevato: domanda sul timeout saltata."
    fi
fi
if [ "$ENABLE_GRUB_1S" -eq 1 ]; then
    info "GRUB: GRUB_TIMEOUT=1 (backup del file originale in $STATE/backups)."
fi

# Touchscreen: tastiera su schermo wvkbd + gesti lisgd, testi e pulsanti grandi.
if [ -z "$ENABLE_TOUCH" ]; then
    touch_default="no"
    touch_devs="$("$REPO_DIR/scripts/icewm-touchscreen" 2>/dev/null | tr '\n' ' ' || true)"
    if [ -n "$touch_devs" ]; then
        touch_default="yes"
        info "Touchscreen rilevato: ${touch_devs% }"
    fi
    if [ "$ASSUME_YES" -eq 1 ]; then
        [ "$touch_default" = "yes" ] && ENABLE_TOUCH=1 || ENABLE_TOUCH=0
    else
        note "Touchscreen: installa wvkbd e lisgd, con tastiera richiamabile dal basso."
        if ask_yes_no "Il PC che stai usando ha un touchscreen? Installa tastiera su schermo e gesti touch" "$touch_default"; then
            ENABLE_TOUCH=1
        else
            ENABLE_TOUCH=0
        fi
    fi
fi
if [ "$ENABLE_TOUCH" -eq 1 ]; then
    info "Touchscreen: wvkbd (tastiera richiamabile con swipe dal basso), lisgd, scaling 1.25."
fi

# LookSwitcher: selettore di temi per la sessione Trinity (NON per icewm).
trinity_present=0
if command -v starttde >/dev/null 2>&1 || [ -d /etc/trinity ] ||
    dpkg -s tdebase-trinity >/dev/null 2>&1; then
    trinity_present=1
fi
if [ -z "$WANT_LOOKSWITCHER" ]; then
    if [ "$trinity_present" -eq 0 ]; then
        WANT_LOOKSWITCHER=0
        info "LookSwitcher: Trinity non rilevato, domanda saltata."
    elif [ "$ASSUME_YES" -eq 1 ]; then
        WANT_LOOKSWITCHER=0
    else
        note "LookSwitcher serve solo alla sessione Trinity e non modifica icewm."
        if ask_yes_no "Installare LookSwitcher (selettore di temi Q4OS), SOLO per la sessione Trinity? Non cambia icewm" no; then
            WANT_LOOKSWITCHER=1
        else
            WANT_LOOKSWITCHER=0
        fi
    fi
fi
if [ "$WANT_LOOKSWITCHER" -eq 1 ] && [ "$trinity_present" -eq 1 ]; then
    info "LookSwitcher: verra' installato per Trinity; icewm continua a usare i suoi tre temi."
elif [ "$trinity_present" -eq 0 ]; then
    WANT_LOOKSWITCHER=0
fi

# XPq4: progetto separato (tema Windows per Trinity), installer .qsi.
if [ -z "$WANT_XPQ4" ]; then
    if [ "$trinity_present" -eq 0 ]; then
        WANT_XPQ4=0
    elif [ "$ASSUME_YES" -eq 1 ]; then
        WANT_XPQ4=0
    else
        note "XPq4 è un progetto separato per il look Windows: https://xpq4.sourceforge.io/"
        if ask_yes_no "Scaricare XPq4 (tema Windows per Trinity) sul Desktop?" no; then
            WANT_XPQ4=1
        else
            WANT_XPQ4=0
        fi
    fi
fi
if [ "$WANT_XPQ4" -eq 1 ] && [ "$trinity_present" -eq 0 ]; then
    WANT_XPQ4=0
fi

# IceWM usa la taskbar nativa: nessuna shell Wayland separata.
WANT_SHELL=icewm

# Terminale: xterm leggero (default) oppure Terminator, più funzioni e più peso.
if [ -z "$WANT_TERMINAL" ]; then
    terminal_default="xterm"
    if [ -r "$CONFIG/icewm/terminal" ]; then
        current_terminal="$(tr -d '[:space:]' < "$CONFIG/icewm/terminal")"
        case "$current_terminal" in
            xterm|terminator) terminal_default="$current_terminal" ;;
        esac
    fi
    if [ "$ASSUME_YES" -eq 1 ]; then
        WANT_TERMINAL=xterm
    elif [ "$QUICK_UPDATE" = "1" ]; then
        WANT_TERMINAL="$terminal_default"
    else
        info "Terminale: xterm è leggero e consigliato sui PC datati."
        info "  Terminator è un terminale evoluto: split, schede e layout,"
        info "  ma richiede più risorse di xterm."
        default_choice=1
        [ "$terminal_default" = "terminator" ] && default_choice=2
        choice="$(ask_choice "Terminale (1=xterm leggero, 2=Terminator evoluto)" "$default_choice" 1 2)"
        case "$choice" in
            1) WANT_TERMINAL=xterm ;;
            2) WANT_TERMINAL=terminator ;;
        esac
    fi
fi
if [ "$SKIP_APT" -eq 1 ] && [ "$WANT_TERMINAL" = "terminator" ] &&
    ! have terminator; then
    warn "Terminator non è installato: con --skip-apt userò xterm come fallback."
    WANT_TERMINAL=xterm
fi

# IceWM è una sessione X11: TDM/Q4OS resta il display manager.
WANT_SDDM=0

if [ -z "$THEME" ]; then
    if [ "$ASSUME_YES" -eq 1 ] || [ ! -r /dev/tty ]; then
        THEME="nordic-cobalt"
    else
        default_choice="1"
        case "$THEME" in
            muted-crimson) default_choice="2" ;;
            sage-emerald) default_choice="3" ;;
        esac
        note "Scegli il tema iniziale: blu Nordic Cobalt, rosso Muted Crimson o verde Sage Emerald."
        choice="$(ask_choice "Tema iniziale (1=blu, 2=rosso tenue, 3=verde salvia)" "$default_choice" 1 2 3)"
        case "$choice" in
            1) THEME="nordic-cobalt" ;;
            2) THEME="muted-crimson" ;;
            3) THEME="sage-emerald" ;;
        esac
    fi
fi

# Tema IceWM: Nitrogen (Oxygen classico), Windows 11 (flat) o win95-dark.
if [ -z "$WANT_SKIN" ]; then
    if [ "$ASSUME_YES" -eq 1 ] || [ ! -r /dev/tty ]; then
        WANT_SKIN=nitrogen
    else
        note "Scegli il tema di IceWM: Nitrogen, Windows 11 (flat) o Windows 95 scuro."
        choice="$(ask_choice "Tema IceWM (1=Nitrogen, 2=Windows 11, 3=Windows 95 scuro)" 1 1 2 3)"
        case "$choice" in
            2) WANT_SKIN=win11 ;;
            3) WANT_SKIN=win95 ;;
            *) WANT_SKIN=nitrogen ;;
        esac
    fi
fi

chromium_installed=0
firefox_installed=0
if have chromium || have chromium-browser; then chromium_installed=1; fi
if have firefox-esr; then firefox_installed=1; fi

if [ -z "$WANT_BROWSER" ]; then
    if [ "$QUICK_UPDATE" = "1" ]; then
        WANT_BROWSER=none
    elif [ "$ASSUME_YES" -eq 1 ]; then
        # Aggiornamento non interattivo: non installare ne' cambiare browser.
        WANT_BROWSER=none
    else
        default_choice=1
        if [ "$chromium_installed" -eq 0 ] && [ "$firefox_installed" -eq 1 ]; then
            default_choice=2
        fi
        if [ "$LOW_RAM" -eq 1 ]; then
            default_choice=4
            note "RAM < 500 MB: un browser moderno può esaurire la memoria. Default: Nessuno."
        fi
        printf '\n%sBrowser:%s\n' "$C_BOLD" "$C_RESET"
        printf '  1) Chromium — motore di Chrome: massima compatibilità con le web app\n'
        printf '     e Chrome Web Store. Usa più RAM: scegli questo se le web app\n'
        printf '     devono funzionare senza sorprese.\n'
        printf '  2) Firefox ESR — Firefox stabile e leggero: più privacy, estensioni\n'
        printf '     Mozilla e meno RAM di Chromium. Consigliato su PC datati.\n'
        printf '  3) Entrambi — Chromium e Firefox ESR, ognuno con le sue estensioni.\n'
        printf '  4) Nessuno — non installare e non modificare nessun browser.\n'
        choice="$(ask_choice "Browser (1=Chromium, 2=Firefox ESR, 3=Entrambi, 4=Nessuno)" "$default_choice" 1 2 3 4)"
        case "$choice" in
            1) WANT_BROWSER=chromium ;;
            2) WANT_BROWSER=firefox ;;
            3) WANT_BROWSER=both ;;
            4) WANT_BROWSER=none ;;
        esac
    fi
fi

# Se si sceglie un browser e l'altro e' gia' installato, chiedi se rimuoverlo.
if [ "$ASSUME_YES" -eq 0 ] && [ "$GUI_CHOICES" -eq 0 ] && [ "$WANT_BROWSER" != "both" ]; then
    if [ "$WANT_BROWSER" = "chromium" ] && [ "$firefox_installed" -eq 1 ]; then
        note "Hai scelto Chromium. Firefox ESR è già installato: puoi tenerlo o rimuoverlo."
        if ask_yes_no "Firefox ESR e' gia' installato. Vuoi disinstallarlo per usare solo Chromium?" no; then
            REMOVE_BROWSER=firefox
        fi
    elif [ "$WANT_BROWSER" = "firefox" ] && [ "$chromium_installed" -eq 1 ]; then
        note "Hai scelto Firefox ESR. Chromium è già installato: puoi tenerlo o rimuoverlo."
        if ask_yes_no "Chromium e' gia' installato. Vuoi disinstallarlo per usare solo Firefox ESR?" no; then
            REMOVE_BROWSER=chromium
        fi
    fi
fi

# qpdfview: lettore PDF leggero, utile sui PC vecchi. Non viene reinstallato.
if [ -z "$WANT_QPDFVIEW" ]; then
    if have qpdfview; then
        WANT_QPDFVIEW=0
        info "qpdfview gia' installato: nessuna reinstallazione."
    elif [ "$SKIP_APT" -eq 1 ]; then
        WANT_QPDFVIEW=0
    elif [ "$QUICK_UPDATE" = "1" ]; then
        # Le vecchie opzioni salvate non hanno QPDFVIEW: non aggiungere nulla.
        WANT_QPDFVIEW=0
    elif [ "$MINIMAL" -eq 1 ]; then
        WANT_QPDFVIEW=0
    elif [ "$ASSUME_YES" -eq 1 ]; then
        WANT_QPDFVIEW=1
    else
        note "qpdfview apre i PDF senza browser ed è leggero sui PC vecchi."
        if ask_yes_no "Installare anche qpdfview, lettore PDF leggero?" yes; then
            WANT_QPDFVIEW=1
        else
            WANT_QPDFVIEW=0
        fi
    fi
fi


printf '\n%sRiepilogo:%s tema %s, shell %s, terminale %s, zram %s, swappiness %s, touchscreen %s, browser %s, qpdfview %s, FreeTube %s\n\n' \
    "$C_BOLD" "$C_RESET" "$(theme_label "$THEME")" \
    "IceWM X11" \
    "$WANT_TERMINAL" \
    "$([ "$ENABLE_ZRAM" -eq 1 ] && echo attivo || echo no)" \
    "$([ "$ENABLE_SWAPPINESS" -eq 1 ] && echo "${SWAPPINESS_VALUE:-auto}" || echo invariato)" \
    "$([ "$ENABLE_TOUCH" -eq 1 ] && echo si || echo no)" \
    "$(browser_label "$WANT_BROWSER")" \
    "$([ "$WANT_QPDFVIEW" -eq 1 ] && echo si || echo no)" \
    "$([ "$WANT_FREETUBE" -eq 1 ] && echo si || echo no)"

# -----------------------------------------------------------------------------
# Installazione pacchetti
# -----------------------------------------------------------------------------
CORE_PKGS=(
    icewm
    xinit
    x11-utils
    x11-xserver-utils
    xauth
    dmenu
    xdotool
    wmctrl
    feh
    scrot
    slock
    lxpolkit
    network-manager-gnome
    pavucontrol
    pulseaudio-utils
    alsa-utils
    brightnessctl
    xterm
    pcmanfm
    btop
    gvfs
    dbus-x11
    curl
    python3-pil
    python3-gi
    python3-gi-cairo
    python3-websockets
    gsettings-desktop-schemas
    libglib2.0-bin
    dconf-gsettings-backend
    gir1.2-gtk-3.0
    libgtk-3-bin
    pkexec
    zram-tools
    rfkill
    fonts-font-awesome
    fonts-jetbrains-mono
    fonts-inter
    fonts-noto-core
    fonts-noto-color-emoji
    adwaita-icon-theme
    hicolor-icon-theme
    librsvg2-common
    xdg-user-dirs
    xdg-utils
    zenity
    libnotify-bin
    jq
)
OPTIONAL_PKGS=(
    dunst
    xdg-desktop-portal-gtk
    gvfs-backends
    playerctl
    upower
    x11-apps
    mousepad
    imagemagick
    mesa-utils
)
TOUCH_PKGS=(
    xinput
    libinput-tools
    python3-evdev
)

selected_packages() {
    local pkg
    local -a packages=("${CORE_PKGS[@]}")
    if [ "$WANT_SHELL" = "noctalia" ]; then
        local -a filtered=()
        for pkg in "${packages[@]}"; do
            case "$pkg" in
                waybar|mako-notifier|fuzzel) continue ;;
            esac
            filtered+=("$pkg")
        done
        packages=("${filtered[@]}")
    fi
    if [ "$WANT_TERMINAL" = "terminator" ]; then
        packages+=(terminator)
    fi
    if [ "$ENABLE_TOUCH" -eq 1 ]; then
        packages+=("${TOUCH_PKGS[@]}")
    fi
    if [ "$MINIMAL" -eq 0 ]; then
        packages+=("${OPTIONAL_PKGS[@]}")
    fi
    printf '%s\n' "${packages[@]}"
}

show_package_plan() {
    local -a packages=("$@")
    [ "${#packages[@]}" -gt 0 ] || return 0
    local installed=0 missing=0 pkg out new_count
    for pkg in "${packages[@]}"; do
        if dpkg -s "$pkg" >/dev/null 2>&1; then
            installed=$((installed + 1))
        else
            missing=$((missing + 1))
        fi
    done
    printf '\nPiano pacchetti (%s):\n' \
        "$([ "$MINIMAL" -eq 1 ] && echo "minimo" || echo "standard")"
    printf '  richiesti: %d · già installati: %d · da installare: %d\n' \
        "${#packages[@]}" "$installed" "$missing"
    out="$(LC_ALL=C apt-get -s install "${packages[@]}" 2>&1 || true)"
    new_count="$(printf '%s\n' "$out" |
        sed -n '/^The following NEW packages will be installed:/,/^[0-9].*upgraded/p' |
        grep -c '^  ' || true)"
    [ -n "$new_count" ] && [ "$new_count" -gt 0 ] &&
        printf '  nuovi pacchetti APT (con dipendenze): %s\n' "$new_count"
    printf '%s\n' "$out" |
        grep -E '^Need to get|^After this operation|^E:' |
        sed 's/^/  /' | head -n 4 || true
    printf '  Nota: browser e TLP hanno flussi separati.\n'
}

install_packages() {
    local -a available=()
    local pkg
    for pkg in "$@"; do
        if apt-cache show "$pkg" >/dev/null 2>&1; then
            available+=("$pkg")
        else
            warn "Pacchetto non disponibile nei repository: $pkg"
        fi
    done
    [ "${#available[@]}" -gt 0 ] || return 0

    if ! sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y \
        --no-install-recommends \
        -o Dpkg::Options::=--force-confdef \
        -o Dpkg::Options::=--force-confold \
        "${available[@]}"; then
        warn "Installazione collettiva fallita: riprovo un pacchetto alla volta."
        for pkg in "${available[@]}"; do
            sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y \
                --no-install-recommends \
                -o Dpkg::Options::=--force-confdef \
                -o Dpkg::Options::=--force-confold \
                "$pkg" || warn "Pacchetto saltato: $pkg"
        done
    fi
}

if [ "$PLAN_ONLY" -eq 1 ]; then
    mapfile -t SELECTED_PKGS < <(selected_packages)
    printf '\nTerminale: %s · Shell: %s · Touchscreen: %s · Profilo: %s\n' \
        "$WANT_TERMINAL" "$WANT_SHELL" \
        "$([ "$ENABLE_TOUCH" -eq 1 ] && echo si || echo no)" \
        "$([ "$MINIMAL" -eq 1 ] && echo minimo || echo standard)"
    show_package_plan "${SELECTED_PKGS[@]}"
    printf '\nNessun pacchetto installato: --plan termina qui.\n'
    exit 0
fi

log "Scelte acquisite. Richiesta privilegi sudo (solo per apt e file di sistema)..."
sudo -v || die "Impossibile ottenere sudo."
# rinnova il timestamp sudo durante l'installazione
( while true; do sudo -n true; sleep 50; kill -0 "$$" 2>/dev/null || exit; done ) 2>/dev/null &
SUDO_KEEPALIVE_PID=$!
trap 'kill "$SUDO_KEEPALIVE_PID" 2>/dev/null || true' EXIT
trap 'err_trap $LINENO' ERR

# Noctalia v5: shell integrata dal repository APT ufficiale del progetto
# (terze parti), solo Debian trixie su amd64/arm64.
# https://docs.noctalia.dev/noctalia/getting-started/installation/
install_noctalia() {
    local arch tmp
    local expected_keyring="2f58e934a5983b41dbd0d9e30fbf246f7eaef1d0c02132cf1d6f69cb87c1074f"
    local expected_sources="0400b8783090fede580d5173978440aeea7b7c443819a29d240da9851910367d"
    arch="$(uname -m)"
    case "$arch" in
        x86_64|amd64|aarch64|arm64) ;;
        *)
            warn "Noctalia supporta solo amd64/arm64 (architettura rilevata: $arch)."
            return 1
            ;;
    esac

    if [ -f /etc/apt/sources.list.d/noctalia-trixie.sources ] &&
        dpkg -s nickh-archive-keyring >/dev/null 2>&1; then
        info "Repository Noctalia gia' configurato: keyring e sources invariati."
        if ! apt-cache show noctalia >/dev/null 2>&1; then
            sudo apt-get update || { warn "apt-get update non riuscito (repository Noctalia)."; return 1; }
        fi
    else
        log "Noctalia: aggiunta del repository APT di terze parti pkg.noctalia.dev..."
        tmp="$(mktemp -d)"
        if ! curl -fL --connect-timeout 10 --max-time 60 -o "$tmp/nickh-archive-keyring.deb" \
                https://pkg.noctalia.dev/deb/nickh-archive-keyring.deb ||
            ! curl -fL --connect-timeout 10 --max-time 60 -o "$tmp/noctalia-trixie.sources" \
                https://pkg.noctalia.dev/deb/noctalia-trixie.sources; then
            rm -rf "$tmp"
            warn "Repository Noctalia: download di keyring/sources non riuscito."
            return 1
        fi
        if ! printf '%s  %s\n%s  %s\n' \
                "$expected_keyring" "$tmp/nickh-archive-keyring.deb" \
                "$expected_sources" "$tmp/noctalia-trixie.sources" |
            sha256sum -c --strict --quiet -; then
            rm -rf "$tmp"
            warn "Repository Noctalia: checksum di keyring/sources non valido. Installazione annullata."
            return 1
        fi
        if ! sudo dpkg -i "$tmp/nickh-archive-keyring.deb" ||
            ! sudo install -m 0644 "$tmp/noctalia-trixie.sources" \
                /etc/apt/sources.list.d/noctalia-trixie.sources; then
            rm -rf "$tmp"
            warn "Repository Noctalia: installazione di keyring/sources non riuscita."
            return 1
        fi
        rm -rf "$tmp"
        if ! sudo apt-get update; then
            warn "apt-get update non riuscito dopo l'aggiunta del repository Noctalia."
            sudo rm -f /etc/apt/sources.list.d/noctalia-trixie.sources
            return 1
        fi
    fi

    if ! sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends noctalia; then
        warn "Pacchetto noctalia non installato."
        return 1
    fi
    have noctalia || { warn "Comando noctalia non trovato dopo l'installazione."; return 1; }
    # VM senza adattatore Bluetooth: BlueZ non parte e ogni avvio di Noctalia
    # aspetta 25 s il D-Bus. Mascherare il servizio fa fallire subito.
    if [ -z "$(ls -A /sys/class/bluetooth 2>/dev/null || true)" ]; then
        sudo systemctl mask bluetooth.service >/dev/null 2>&1 &&
            ok "Nessun adattatore Bluetooth: servizio mascherato (avvio rapido)."
    else
        sudo systemctl unmask bluetooth.service >/dev/null 2>&1 || true
    fi
    ok "Noctalia v5 installato (repository di terze parti pkg.noctalia.dev)."
}

install_browser_extensions() {
    local policy_dir="/etc/chromium/policies/managed"
    local policy_file="$policy_dir/icewm-q4os-extensions.json"

    if ! have chromium && ! have chromium-browser; then
        warn "Chromium non installato: estensioni non configurate."
        return 0
    fi

    if [ -r "$policy_file" ] &&
        grep -q 'ddkjiahejlhfcafbddmgiahcphecmpfh' "$policy_file" &&
        grep -q 'pkehgijcmpdhfbdbbnkijodmdjhbjlgp' "$policy_file" &&
        grep -q 'omkfmpieigblcllmkgbflkikinpkodlk' "$policy_file" &&
        grep -q 'ManagedBookmarks' "$policy_file" &&
        grep -q 'youtube.it/' "$policy_file"; then
        info "Chromium: estensioni e preferito YouTube gia' configurati: nessuna modifica."
        return 0
    fi

    backup_file "$policy_file" "system/icewm-q4os-extensions.json"
    sudo install -d -m 0755 "$policy_dir"
    # Policy Chromium: force_installed scarica le estensioni dal Chrome Web Store
    # al primo avvio. ddkjiahejlhfcafbddmgiahcphecmpfh = uBlock Origin Lite,
    # pkehgijcmpdhfbdbbnkijodmdjhbjlgp = Privacy Badger,
    # omkfmpieigblcllmkgbflkikinpkodlk = enhanced-h264ify.
    # enhanced-h264ify blocca AV1 e VP9 di default: YouTube serve H.264 (avc1),
    # decodificabile in hardware anche su GPU vecchie. I 60fps restano attivi.
    sudo tee "$policy_file" >/dev/null <<'EOF'
{
  "BookmarkBarEnabled": true,
  "ManagedBookmarks": [
    { "toplevel_name": "icewm-q4os" },
    { "name": "YouTube 360p", "url": "https://youtube.it/" }
  ],
  "ExtensionSettings": {
    "ddkjiahejlhfcafbddmgiahcphecmpfh": {
      "installation_mode": "force_installed",
      "update_url": "https://clients2.google.com/service/update2/crx"
    },
    "pkehgijcmpdhfbdbbnkijodmdjhbjlgp": {
      "installation_mode": "force_installed",
      "update_url": "https://clients2.google.com/service/update2/crx"
    },
    "omkfmpieigblcllmkgbflkikinpkodlk": {
      "installation_mode": "force_installed",
      "update_url": "https://clients2.google.com/service/update2/crx"
    }
  }
}
EOF
    sudo chmod 0644 "$policy_file"
    ok "Chromium: uBlock Origin Lite, Privacy Badger ed enhanced-h264ify installate da policy al primo avvio."
}

install_chromium_runtime() {
    local flags_file="/etc/chromium.d/zz-icewm-q4os"
    local ext_dir="/usr/share/icewm-q4os/chromium/youtube-360"

    sudo install -d -m 0755 "$ext_dir"
    sudo install -m 0644 "$REPO_DIR/configs/chromium/youtube-360/manifest.json" "$ext_dir/manifest.json"
    sudo install -m 0644 "$REPO_DIR/configs/chromium/youtube-360/content.js" "$ext_dir/content.js"
    sudo install -m 0644 "$REPO_DIR/configs/chromium/youtube-360/page.js" "$ext_dir/page.js"

    backup_file "$flags_file" "system/zz-icewm-q4os-chromium"
    sudo install -d -m 0755 /etc/chromium.d
    # X11: nessun flag Wayland. L'estensione locale imposta YouTube a 360p:
    # meno CPU, meno RAM e decodifica più facile.
    sudo tee "$flags_file" >/dev/null <<EOF
# icewm-q4os: X11 e YouTube 360p
export CHROMIUM_FLAGS="\$CHROMIUM_FLAGS --load-extension=$ext_dir"
EOF
    sudo chmod 0644 "$flags_file"
    ok "Chromium: X11 e YouTube 360p configurati."
}

install_cage_helper() {
    if [ "$SKIP_APT" -eq 0 ]; then
        install_packages cage
    fi
    if ! command -v cage >/dev/null 2>&1; then
        return 0
    fi
    # Cage legge /dev/input direttamente: senza gruppo input non vede
    # mouse e tastiera, anche se il wrapper di sessione e' corretto.
    local user_name="${USER:-$(id -un)}"
    if ! id -nG "$user_name" 2>/dev/null | tr ' ' '\n' | grep -qx input; then
        if sudo usermod -aG input "$user_name"; then
            info "Utente aggiunto al gruppo input: Cage funziona dal prossimo login."
        else
            warn "Impossibile aggiungere $user_name al gruppo input: Cage non ricevera' mouse e tastiera."
        fi
    fi
    if [ "$SKIP_APT" -eq 1 ]; then
        return 0
    fi
    # /usr/local/bin precede /usr/bin: la console mostra le istruzioni.
    sudo install -m 0755 "$REPO_DIR/scripts/cage-with-help" /usr/local/bin/cage
}

install_audio_keys() {
    local keyd_conf="/etc/keyd/default.conf"
    local helper="/usr/local/bin/icewm-audio-key"

    if [ "$SKIP_APT" -eq 1 ]; then
        warn "Tasti volume non configurati con --skip-apt."
        return 1
    fi
    install_packages keyd
    if ! command -v keyd >/dev/null 2>&1 && ! command -v keyd.rvaiya >/dev/null 2>&1; then
        warn "keyd non disponibile: tasti volume non mappati."
        return 1
    fi

    sudo install -d -m 0755 /etc/keyd
    if [ -r "$keyd_conf" ] && ! grep -q 'icewm-q4os' "$keyd_conf"; then
        backup_file "$keyd_conf" "system/keyd-default.conf"
        warn "keyd: config personale salvata; non la sovrascrivo."
    elif [ ! -r "$keyd_conf" ]; then
        sudo tee "$keyd_conf" >/dev/null <<'EOF'
# icewm-q4os: tasti volume, anche dentro Cage
[ids]
*

[main]
volumeup = command(/usr/local/bin/icewm-audio-key up)
volumedown = command(/usr/local/bin/icewm-audio-key down)
mute = command(/usr/local/bin/icewm-audio-key mute)
EOF
        sudo chmod 0644 "$keyd_conf"
    fi

    sudo install -m 0755 "$REPO_DIR/scripts/icewm-audio-key" "$helper"
    sudo systemctl enable keyd >/dev/null 2>&1 || true
    sudo systemctl restart keyd >/dev/null 2>&1 || warn "keyd non riavviato."
    ok "Tasti volume mappati con keyd (anche in Cage)."
}

remove_flatpak() {
    # Scelta esplicita dell'utente: niente Flatpak/Flathub sul sistema.
    if command -v flatpak >/dev/null 2>&1; then
        sudo flatpak uninstall --all -y >/dev/null 2>&1 || true
        sudo flatpak remote-delete --system flathub >/dev/null 2>&1 || true
        sudo env DEBIAN_FRONTEND=noninteractive apt-get purge -y flatpak >/dev/null 2>&1 || true
    fi
    sudo rm -rf /var/lib/flatpak /etc/flatpak 2>/dev/null || true
    rm -rf "$HOME/.local/share/flatpak" "$HOME/.var/app/io.freetubeapp.FreeTube" 2>/dev/null || true
}

freetube_installed_version() {
    dpkg-query -W -f='${db:Status-Status} ${Version}' freetube 2>/dev/null |
        awk '$1 == "installed" { print $2; exit }'
}

freetube_repo_version() {
    LC_ALL=C apt-cache policy freetube 2>/dev/null |
        awk '/Candidate:/ { print $2; exit }'
}

version_ge() {
    [ -n "${1:-}" ] && [ -n "${2:-}" ] && dpkg --compare-versions "$1" ge "$2"
}

# Installa FreeTube dal repo solo se manca o se la versione installata e'
# piu' vecchia di quella disponibile. Mai reinstallare la stessa versione.
freetube_apt_update() {
    local installed="${1:-}" candidate
    candidate="$(freetube_repo_version)"
    if [ -n "$installed" ] && version_ge "$installed" "$candidate"; then
        ok "FreeTube $installed gia' aggiornato (repo: ${candidate:-?}): nessuna reinstallazione."
        return 0
    fi
    sudo apt-mark unhold freetube >/dev/null 2>&1 || true
    if [ -n "$installed" ]; then
        log "Aggiorno FreeTube $installed -> ${candidate:-ultima versione}..."
    else
        log "Installazione FreeTube dal repository APT (circa 100 MB)..."
    fi
    if ! sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y freetube; then
        warn "Installazione FreeTube dal repository non riuscita."
        return 1
    fi
    ok "FreeTube aggiornato dal repo APT."
}

install_freetube() {
    local key_url="https://ghaaapt.github.io/freetube-apt/freetube-archive-keyring.asc"
    local keyring="/usr/share/keyrings/freetube-archive-keyring.gpg"
    local sources="/etc/apt/sources.list.d/freetube.sources"
    local tmp_key
    local free_kb
    local installed
    local pin_version="0.23.15"
    local pin_mode="${FREETUBE_PIN:-$pin_version}"

    if [ "$SKIP_APT" -eq 1 ]; then
        warn "FreeTube non installato con --skip-apt."
        return 1
    fi
    installed="$(freetube_installed_version)"

    # Gia' installato e non piu' vecchio del target: non toccare nulla.
    # Il pin evita il bug SABR, quindi una versione piu' recente non va
    # abbassata; si aggiorna solo quando quella del PC e' piu' vecchia.
    if [ -n "$installed" ] && [ "$pin_mode" != "latest" ] &&
        version_ge "$installed" "$pin_version"; then
        sudo apt-mark hold freetube >/dev/null 2>&1 || true
        ok "FreeTube $installed gia' installato: nessuna reinstallazione."
        return 0
    fi

    free_kb="$(df -Pk / 2>/dev/null | awk 'NR == 2 { print $4 }')"
    if [ -n "$free_kb" ] && [ "$free_kb" -lt 250000 ]; then
        warn "Spazio insufficiente per FreeTube: servono circa 250 MB liberi, trovati $((free_kb / 1024)) MB."
        return 1
    fi

    log "Configurazione repository APT FreeTube (GHaaAPT)..."
    if [ ! -r "$keyring" ]; then
        tmp_key="$(mktemp --suffix=.asc)"
        if ! curl -fsSL --proto '=https' --proto-redir '=https' --max-time 60 \
            -o "$tmp_key" "$key_url"; then
            rm -f "$tmp_key"
            warn "Chiave repo FreeTube non scaricata."
            return 1
        fi
        if ! gpg --dearmor <"$tmp_key" | sudo tee "$keyring" >/dev/null; then
            rm -f "$tmp_key"
            warn "Chiave repo FreeTube non importata."
            return 1
        fi
        sudo chmod 0644 "$keyring"
        rm -f "$tmp_key"
    fi
    sudo install -d -m 0755 /etc/apt/sources.list.d
    sudo tee "$sources" >/dev/null <<'EOF'
Types: deb
URIs: https://ghaaapt.github.io/freetube-apt/
Suites: stable
Components: main
Signed-By: /usr/share/keyrings/freetube-archive-keyring.gpg
EOF
    sudo chmod 0644 "$sources"
    sudo env DEBIAN_FRONTEND=noninteractive apt-get update -qq ||
        warn "apt update dopo il repo FreeTube ha segnalato errori: proseguo."

    if ! apt-cache show freetube >/dev/null 2>&1; then
        warn "Pacchetto FreeTube non disponibile nel repo appena aggiunto."
        return 1
    fi

    # FreeTube 0.24+ usa SABR in modo obbligatorio: su molte reti/versioni
    # entra nel loop "reloading player according to SABR request".
    # 0.23.15 e' l'ultima senza SABR e riproduce i video con i vecchi flussi.
    local pin_sha="2b773bba2d9f58daa78fd259de725daa8331405816b542434e9a912294dd4b89"
    local pin_url=""
    local tmp_deb=""
    if [ "$pin_mode" = "latest" ]; then
        freetube_apt_update "$installed" || return 1
        return 0
    fi

    case "$(dpkg --print-architecture)" in
        amd64)
            pin_url="https://github.com/FreeTubeApp/FreeTube/releases/download/v${pin_version}-beta/freetube_${pin_version}_beta_amd64.deb"
            ;;
        *)
            warn "FreeTube ${pin_version} pinnato solo su amd64: uso l'ultima versione (puo' avere il bug SABR)."
            freetube_apt_update "$installed" || return 1
            return 0
            ;;
    esac

    if [ -n "$installed" ]; then
        log "Aggiornamento FreeTube $installed -> ${pin_version} (senza SABR)..."
    else
        log "Installazione FreeTube ${pin_version} (senza SABR)..."
    fi
    tmp_deb="$(mktemp --suffix=.deb)"
    if ! curl -fL --proto '=https' --proto-redir '=https' --retry 2 \
        --max-time 300 -o "$tmp_deb" "$pin_url"; then
        rm -f "$tmp_deb"
        warn "Download FreeTube ${pin_version} non riuscito: uso l'ultima versione."
        freetube_apt_update "$installed" || return 1
        return 0
    fi
    if ! echo "${pin_sha}  ${tmp_deb}" | sha256sum -c - >/dev/null 2>&1; then
        rm -f "$tmp_deb"
        warn "Checksum FreeTube ${pin_version} non valido: uso l'ultima versione."
        freetube_apt_update "$installed" || return 1
        return 0
    fi
    if ! sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y \
        --allow-downgrades "$tmp_deb"; then
        rm -f "$tmp_deb"
        warn "Installazione FreeTube ${pin_version} non riuscita."
        return 1
    fi
    rm -f "$tmp_deb"
    sudo apt-mark hold freetube >/dev/null 2>&1 || true
    if [ -n "$installed" ]; then
        ok "FreeTube aggiornato a ${pin_version} e bloccato (niente SABR; apt non lo aggiorna)."
    else
        ok "FreeTube ${pin_version} installato e bloccato (niente SABR; apt non lo aggiorna)."
    fi
    info "Per tornare all'ultima versione: sudo apt-mark unhold freetube && FREETUBE_PIN=latest ./install.sh"
}

configure_freetube() {
    local dir="$CONFIG/FreeTube"
    local db="$dir/settings.db"

    if pgrep -x freetube >/dev/null 2>&1; then
        warn "FreeTube e' aperto: chiudilo e rilancia l'installer per applicare i 360p."
        return 1
    fi
    mkdir -p "$dir"
    chmod 0700 "$dir" 2>/dev/null || true
    if python3 - "$db" <<'PY'
import json
import os
import sys

path = sys.argv[1]
docs = []
if os.path.exists(path):
    with open(path, encoding="utf-8") as handle:
        for line in handle:
            line = line.strip()
            if not line:
                continue
            try:
                doc = json.loads(line)
            except ValueError:
                continue
            if isinstance(doc, dict) and "_id" in doc:
                docs.append(doc)

docs = [doc for doc in docs
        if doc.get("_id") not in ("defaultQuality", "checkForUpdates")]
docs.append({"_id": "defaultQuality", "value": "360"})
docs.append({"_id": "checkForUpdates", "value": False})
# Una sola voce per _id (NeDB compatta cosi' al prossimo avvio).
docs = list({doc["_id"]: doc for doc in docs}.values())

tmp = path + ".icewm-q4os.tmp"
with open(tmp, "w", encoding="utf-8") as handle:
    for doc in docs:
        handle.write(json.dumps(doc, separators=(",", ":"), ensure_ascii=False))
        handle.write("\n")
os.chmod(tmp, 0o600)
os.replace(tmp, path)
PY
    then
        ok "FreeTube: qualita' 360p, controllo aggiornamenti disattivato."
    else
        warn "Impossibile configurare FreeTube (360p/aggiornamenti)."
    fi
}

install_firefox_extensions() {
    # Questa build di Firefox ESR applica la policy distribuita dal pacchetto;
    # /etc/firefox-esr/policies ha priorità sulla policy del pacchetto; si aggiorna anche
    # /usr/share. Un aggiornamento del pacchetto lo sostituisce e l'installer
    # lo ripristina alla successiva esecuzione.
    local policy_file="/etc/firefox-esr/policies/policies.json"
    local policy_dir
    policy_dir="$(dirname "$policy_file")"
    local dist_policy="/usr/share/firefox-esr/distribution/policies.json"
    local ext_dir="/usr/share/firefox-esr/distribution/extensions"
    local xpi="$ext_dir/{9a41dee2-b924-4161-a971-7fb35c053a4a}.xpi"

    if ! have firefox-esr; then
        warn "Firefox ESR non installato: estensioni non configurate."
        return 0
    fi
    local ff_xpi="$ext_dir/youtube-360@icewm-q4os.xpi"
    if [ -r "$policy_file" ] && [ -r "$xpi" ] && [ -r "$ff_xpi" ] &&
        grep -q 'uBlock0@raymondhill.net' "$policy_file" &&
        grep -q 'jid1-MnnxcxisBPnSXQ@jetpack' "$policy_file" &&
        grep -q '9a41dee2-b924-4161-a971-7fb35c053a4a' "$policy_file" &&
        grep -q 'youtube.it/' "$policy_file"; then
        info "Firefox ESR: estensioni e preferito YouTube gia' configurati: nessuna modifica."
        return 0
    fi

    backup_file "$policy_file" "system/firefox-esr-distribution-policies.json"
    sudo install -d -m 0755 "$policy_dir"
    # /etc ha priorita' sulla policy del pacchetto: parti da quella del
    # pacchetto per non perdere le protezioni predefinite di Firefox ESR.
    sudo python3 - "$dist_policy" "$policy_file" <<'PY'
import json
import os
import sys
import tempfile

dist, dst = sys.argv[1], sys.argv[2]
data = None
for path in (dst, dist, "/usr/lib/firefox-esr/distribution/policies.json"):
    try:
        with open(path, encoding="utf-8") as handle:
            data = json.load(handle)
        break
    except (OSError, ValueError):
        continue
if data is None:
    data = {}
policies = data.setdefault("policies", {})
prefs = policies.setdefault("Preferences", {})
prefs["xpinstall.signatures.required"] = {"Value": False, "Status": "default"}
prefs["dom.ipc.processCount"] = {"Value": 2, "Status": "default"}
prefs["browser.tabs.unloadOnLowMemory"] = {"Value": True, "Status": "default"}
policies["DisplayBookmarksToolbar"] = True
bookmark_url = "https://youtube.it/"
bookmarks = policies.setdefault("Bookmarks", [])
if not any(item.get("URL") == bookmark_url for item in bookmarks if isinstance(item, dict)):
    bookmarks.append({
        "Title": "YouTube 360p",
        "URL": bookmark_url,
        "Placement": "toolbar",
        "Folder": "icewm-q4os",
    })
extensions = policies.setdefault("ExtensionSettings", {})
for ext_id, url in {
    "uBlock0@raymondhill.net":
        "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi",
    "jid1-MnnxcxisBPnSXQ@jetpack":
        "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi",
    "9a41dee2-b924-4161-a971-7fb35c053a4a":
        "https://addons.mozilla.org/firefox/downloads/latest/enhanced-h264ify/latest.xpi",
}.items():
    extensions[ext_id] = {
        "installation_mode": "force_installed",
        "install_url": url,
        "private_browsing": True,
        "default_area": "navbar",
    }
fd, tmp = tempfile.mkstemp(dir=os.path.dirname(dst), prefix=".policies.")
with os.fdopen(fd, "w", encoding="utf-8") as handle:
    json.dump(data, handle, indent=2, ensure_ascii=False)
    handle.write("\n")
os.chmod(tmp, 0o644)
os.replace(tmp, dst)
PY
    sudo chmod 0644 "$policy_file"
    if [ -d "$(dirname "$dist_policy")" ]; then
        sudo install -m 0644 "$policy_file" "$dist_policy"
    fi

    # enhanced-h264ify da policy non viene installata da questa build di
    # Firefox ESR; il file in distribution/extensions invece viene caricato.
    local tmp_xpi
    sudo install -d -m 0755 "$ext_dir"
    tmp_xpi="$(mktemp)"
    if curl -fsSL --proto '=https' --proto-redir '=https' --max-time 60 \
        "https://addons.mozilla.org/firefox/downloads/latest/enhanced-h264ify/latest.xpi" \
        -o "$tmp_xpi"; then
        sudo install -m 0644 "$tmp_xpi" "$xpi"
    else
        warn "enhanced-h264ify non scaricata: riprova con l'aggiornamento."
    fi
    rm -f "$tmp_xpi"
    # Estensione locale 360p per Firefox ESR: la build installata non accetta
    # XPI non firmati via policy, quindi usiamo distribution/extensions.
    local ff_src="$REPO_DIR/configs/firefox/youtube-360"
    local ff_tmp
    ff_tmp="$(mktemp --suffix=.xpi)"
    python3 - "$ff_src" "$ff_tmp" <<'PY'
import os
import sys
import zipfile

src, out = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as archive:
    for name in ("manifest.json", "content.js", "page.js"):
        archive.write(os.path.join(src, name), name)
PY
    sudo install -m 0644 "$ff_tmp" "$ff_xpi"
    rm -f "$ff_tmp"
    ok "Firefox ESR: estensioni e YouTube 360p installate."
}

install_firefox() {
    if [ "$SKIP_APT" -eq 1 ]; then
        if have firefox-esr; then
            info "Firefox ESR gia' installato; nessuna modifica (--skip-apt)."
            return 0
        fi
        warn "Firefox ESR non installato e --skip-apt attivo."
        return 1
    fi

    if have firefox-esr; then
        info "Firefox ESR gia' installato: aggiornamenti dal repository Debian."
        return 0
    fi
    log "Installazione Firefox ESR dal repository Debian..."
    install_packages firefox-esr
    have firefox-esr
}

remove_browser() {
    local browser="$1"
    local -a packages=()
    local pkg
    case "$browser" in
        chromium) packages=(chromium chromium-browser) ;;
        firefox) packages=(firefox-esr) ;;
        librewolf) packages=(librewolf) ;;
        *) return 0 ;;
    esac
    local -a installed=()
    for pkg in "${packages[@]}"; do
        if dpkg -s "$pkg" >/dev/null 2>&1; then
            installed+=("$pkg")
        fi
    done
    [ "${#installed[@]}" -gt 0 ] || return 0
    log "Disinstallazione di ${installed[*]}..."
    if sudo env DEBIAN_FRONTEND=noninteractive apt-get remove -y "${installed[@]}"; then
        rm -f "$APPDATA/$browser.desktop" "$APPDATA/$browser-cage.desktop"
        ok "Disinstallato: ${installed[*]}"
    else
        warn "Disinstallazione non riuscita: ${installed[*]}"
    fi
}

# Rimuove i pacchetti dell'altra shell, se presenti. Usata dopo aver scelto
# e verificato la shell: Noctalia toglie Waybar/Mako/swaybg/Fuzzel; Waybar
# toglie Noctalia. Non interrompe l'installazione se apt fallisce.
remove_shell_packages() {
    local -a to_remove=()
    local pkg
    for pkg in "$@"; do
        if dpkg -s "$pkg" >/dev/null 2>&1; then
            to_remove+=("$pkg")
        fi
    done
    [ "${#to_remove[@]}" -gt 0 ] || return 0
    log "Rimozione della shell non scelta: ${to_remove[*]}"
    if sudo env DEBIAN_FRONTEND=noninteractive apt-get remove -y "${to_remove[@]}"; then
        ok "Rimossi: ${to_remove[*]}"
    else
        warn "Rimozione non riuscita: ${to_remove[*]}. Provo con purge."
    fi
    local -a leftovers=()
    for pkg in "$@"; do
        dpkg -s "$pkg" >/dev/null 2>&1 && leftovers+=("$pkg")
    done
    if [ "${#leftovers[@]}" -gt 0 ]; then
        if sudo env DEBIAN_FRONTEND=noninteractive apt-get purge -y "${leftovers[@]}"; then
            ok "Purgati: ${leftovers[*]}"
        else
            warn "Shell doppia: restano ${leftovers[*]}; verrà avviata solo quella scelta."
        fi
    fi
}

if [ "$SKIP_APT" -eq 1 ]; then
    warn "Installazione pacchetti saltata (--skip-apt)."
    if [ "$WANT_LOOKSWITCHER" -eq 1 ]; then
        warn "LookSwitcher non installato con --skip-apt."
        WANT_LOOKSWITCHER=0
    fi
else
    log "Aggiornamento elenco pacchetti..."
    sudo env DEBIAN_FRONTEND=noninteractive apt-get update -qq || warn "apt-get update ha segnalato errori: proseguo."

    if ! apt-cache show icewm >/dev/null 2>&1; then
        die "icewm non e' disponibile nei repository di questa release.
Q4OS 6.x (Debian 13) include icewm; Q4OS 5.x / Debian 12 no.
Aggiorna a Q4OS 6 oppure usa una release Debian 13 o successiva."
    fi

    mapfile -t SELECTED_PKGS < <(selected_packages)
    show_package_plan "${SELECTED_PKGS[@]}"
    log "Installazione pacchetti (puo' richiedere qualche minuto)..."
    install_packages "${SELECTED_PKGS[@]}"
    # Risparmio energetico: TLP è system-wide e resta attivo anche in Cage.
    # Non lo installiamo se un altro gestore (PPD/auto-cpufreq) è presente.
    power_conflict=0
    for power_pkg in power-profiles-daemon auto-cpufreq; do
        dpkg -s "$power_pkg" >/dev/null 2>&1 && power_conflict=1
    done
    if [ "$power_conflict" -eq 0 ] &&
        ! [ -x /usr/sbin/tlp ] && ! command -v tlp >/dev/null 2>&1 &&
        apt-cache show tlp >/dev/null 2>&1; then
        log "Installazione TLP (risparmio energetico, attivo anche in Cage)..."
        install_packages tlp || warn "TLP non installato."
        # tlp-rdw è opzionale e non disponibile in tutte le versioni.
        install_packages tlp-rdw >/dev/null 2>&1 || true
    elif [ "$power_conflict" -eq 1 ]; then
        info "Risparmio energetico: altro gestore presente, TLP non installato."
    fi
    if [ "$power_conflict" -eq 0 ] &&
        { [ -x /usr/sbin/tlp ] || command -v tlp >/dev/null 2>&1; }; then
        sudo systemctl enable --now tlp.service >/dev/null 2>&1 ||
            warn "TLP installato ma il servizio non è stato avviato."
    fi
    remove_flatpak || true
    install_audio_keys || true

    if [ "$ENABLE_ZRAM" -eq 1 ]; then
        if apt-cache show zram-tools >/dev/null 2>&1; then
            sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends zram-tools ||
                warn "zram-tools non installato."
        else
            warn "zram-tools non disponibile: zram non verra' configurato."
        fi
    fi

    if [ "$WANT_LOOKSWITCHER" -eq 1 ] && [ "$trinity_present" -eq 1 ]; then
        lsw_pkg=""
        for candidate in lookswitcher-trinity lookswitcher; do
            if apt-cache show "$candidate" >/dev/null 2>&1; then
                lsw_pkg="$candidate"
                break
            fi
        done
        if [ -n "$lsw_pkg" ]; then
            log "Installazione LookSwitcher per Trinity ($lsw_pkg)..."
            if sudo env DEBIAN_FRONTEND=noninteractive apt-get install -y \
                --no-install-recommends "$lsw_pkg"; then
                ok "LookSwitcher installato: selettore temi disponibile in Trinity."
            else
                warn "LookSwitcher non installato: Trinity resta senza selettore temi."
                WANT_LOOKSWITCHER=0
            fi
        else
            warn "LookSwitcher non disponibile nei repository Q4OS: nessuna modifica."
            WANT_LOOKSWITCHER=0
        fi
    fi
fi

# Noctalia solo se scelta e installabile: in ogni caso di fallimento si resta
# su Waybar + Fuzzel, senza interrompere l'installazione.
if [ "$WANT_SHELL" = "noctalia" ]; then
    shell_ok=1
    if [ "$SKIP_APT" -eq 1 ] && ! have noctalia; then
        warn "Noctalia non installabile con --skip-apt: uso Waybar + Fuzzel."
        shell_ok=0
    elif ! have apt-get; then
        warn "Noctalia richiede apt (Debian/Q4OS): uso Waybar + Fuzzel."
        shell_ok=0
    else
        case " $OS_ID $OS_LIKE " in
            *debian*|*q4os*) ;;
            *)
                warn "Noctalia richiede Debian/Q4OS (repository APT dedicato): uso Waybar + Fuzzel."
                shell_ok=0
                ;;
        esac
    fi
    if [ "$shell_ok" -eq 1 ] && [ "$SKIP_APT" -ne 1 ] && ! install_noctalia; then
        warn "Installazione di Noctalia non riuscita: uso Waybar + Fuzzel."
        shell_ok=0
    fi
    if [ "$shell_ok" -eq 0 ]; then
        WANT_SHELL=waybar
        # Se avevamo saltato Waybar/Mako/swaybg per Noctalia, li installiamo ora.
        if [ "$SKIP_APT" -ne 1 ] && have apt-get; then
            log "Ripristino Waybar + Mako + swaybg per il fallback..."
            install_packages waybar mako-notifier swaybg
        fi
    fi
fi

# Shell esclusiva: rimuove davvero i pacchetti dell'altra shell.
if [ "$SKIP_APT" -ne 1 ] && have apt-get; then
    if [ "$WANT_SHELL" = "noctalia" ]; then
        remove_shell_packages waybar mako-notifier fuzzel
    else
        remove_shell_packages noctalia noctalia-data
    fi
elif [ "$WANT_SHELL" = "noctalia" ]; then
    warn "Noctalia scelto con --skip-apt: Waybar/Fuzzel non vengono rimossi (non verranno avviati)."
fi

if { [ "$WANT_BROWSER" = "chromium" ] || [ "$WANT_BROWSER" = "both" ]; }; then
    if ! have chromium && ! have chromium-browser; then
        if [ "$SKIP_APT" -eq 1 ]; then
            warn "Chromium non installato e --skip-apt attivo: estensioni non configurate."
        else
            log "Installazione Chromium (solo se mancante)..."
            install_packages chromium
        fi
    else
        info "Chromium gia' installato: non viene reinstallato."
    fi
    if have chromium || have chromium-browser; then
        log "Configurazione estensioni Chromium mancanti..."
        install_browser_extensions
        install_chromium_runtime
    else
        warn "Chromium assente: estensioni non installate."
    fi
elif { [ "$WANT_BROWSER" = "firefox" ] || [ "$WANT_BROWSER" = "both" ]; }; then
    install_firefox || true
    if have firefox-esr; then
        log "Configurazione estensioni Firefox ESR..."
        install_firefox_extensions
    else
        warn "Firefox ESR assente: estensioni non installate."
    fi
else
    info "Nessun browser scelto: nessuna installazione."
fi

# Con "both" il primo ramo ha installato Chromium: installa anche Firefox ESR
# prima di configurare estensioni e preferiti di entrambi.
if [ "$WANT_BROWSER" = "both" ]; then
    install_firefox || true
fi

# Se entrambi i browser restano installati, entrambi ricevono estensioni e
# preferito YouTube 360p; l'altro browser viene rimosso solo dopo.
if [ "$WANT_BROWSER" != "none" ] && { have chromium || have chromium-browser; }; then
    install_browser_extensions
    install_chromium_runtime
fi
if [ "$WANT_BROWSER" != "none" ] && have firefox-esr; then
    install_firefox_extensions
fi

# Migrazione da LibreWolf a Firefox ESR: rimuove le vecchie voci di menu.
# Se si sceglie Firefox ESR, disinstalla anche LibreWolf (tranne --skip-apt).
rm -f "$APPDATA/librewolf.desktop" "$APPDATA/librewolf-cage.desktop"
if [ "$WANT_BROWSER" = "firefox" ] && [ "$SKIP_APT" -ne 1 ] && have librewolf; then
    remove_browser librewolf
fi

if [ -n "$REMOVE_BROWSER" ]; then
    selected_ok=0
    case "$WANT_BROWSER" in
        chromium)
            if have chromium || have chromium-browser; then selected_ok=1; fi ;;
        firefox)
            if have firefox-esr; then selected_ok=1; fi ;;
    esac
    if [ "$selected_ok" -eq 1 ] && [ "$SKIP_APT" -ne 1 ]; then
        remove_browser "$REMOVE_BROWSER"
    else
        warn "Browser scelto non disponibile: non rimuovo $REMOVE_BROWSER."
    fi
fi

if [ "$WANT_QPDFVIEW" -eq 1 ]; then
    if have qpdfview; then
        info "qpdfview gia' installato: non viene reinstallato."
    elif [ "$SKIP_APT" -eq 1 ]; then
        warn "qpdfview non installato e --skip-apt attivo: nessuna modifica."
    else
        log "Installazione qpdfview (lettore PDF leggero)..."
        install_packages qpdfview
    fi
else
    info "qpdfview non richiesto: nessuna modifica."
fi

if [ "$WANT_FREETUBE" -eq 1 ]; then
    install_freetube || true
    if command -v freetube >/dev/null 2>&1; then
        configure_freetube || true
    fi
else
    info "FreeTube non richiesto: nessuna modifica."
fi


required_cmds=(icewm python3 dmenu feh scrot)
if [ "$WANT_TERMINAL" = "terminator" ]; then
    required_cmds+=(terminator)
else
    required_cmds+=(xterm)
fi
for required_cmd in "${required_cmds[@]}"; do
    if ! command -v "$required_cmd" >/dev/null 2>&1; then
        die "Comando essenziale mancante: $required_cmd. Controlla l'installazione apt."
    fi
done
python3 -c 'import PIL' >/dev/null 2>&1 || die "python3-pil mancante: impossibile generare gli sfondi."

ok "Stack X11 IceWM installato."

# -----------------------------------------------------------------------------
# Backup configurazioni esistenti (un solo backup, vedi backup_ensure)
# -----------------------------------------------------------------------------
backup_ensure
backup_tree "$CONFIG/icewm" "config/icewm"
backup_tree "$HOME/.icewm" "config/icewm-home"
backup_tree "$CONFIG/waybar" "config/waybar"
backup_tree "$CONFIG/fuzzel" "config/fuzzel"
backup_tree "$CONFIG/mako" "config/mako"
backup_tree "$CONFIG/wlogout" "config/wlogout"
backup_tree "$CONFIG/gtk-3.0" "config/gtk-3.0"
backup_tree "$CONFIG/gtk-4.0" "config/gtk-4.0"
for entry in icewm-theme-switcher icewm-menu-editor icewm-help; do
    backup_tree "$APPDATA/$entry.desktop" "config/applications/$entry.desktop"
done
backup_tree "$APPDATA/icewm-zram.desktop" "config/applications/icewm-zram.desktop"
backup_tree "$APPDATA/icewm-doctor.desktop" "config/applications/icewm-doctor.desktop"
backup_tree "$APPDATA/icewm-app-manager.desktop" "config/applications/icewm-app-manager.desktop"
backup_tree "$APPDATA/icewm-update-gui.desktop" "config/applications/icewm-update-gui.desktop"
backup_tree "$APPDATA/icewm-preferences.desktop" "config/applications/icewm-preferences.desktop"
backup_tree "$APPDATA/icewm-sysinfo.desktop" "config/applications/icewm-sysinfo.desktop"

# XPq4: scarica l'installer ufficiale e lo avvia (GUI). Non blocca lo script.
install_xpq4() {
    local url="https://xpq4.sourceforge.io/setup_xpq4-trinity_5.6-a1.qsi"
    local desktop=""
    local dest_dir=""
    local dest=""
    if command -v xdg-user-dir >/dev/null 2>&1; then
        desktop="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
    fi
    [ -n "$desktop" ] || desktop="$HOME/Desktop"
    dest_dir="$desktop/INSTALLER XPQ4"
    dest="$dest_dir/setup_xpq4-trinity_5.6-a1.qsi"
    if ! command -v curl >/dev/null 2>&1; then
        warn "XPq4: curl non disponibile, scaricalo da $url"
        return 1
    fi
    mkdir -p "$dest_dir" 2>/dev/null || true
    log "Download XPq4 per Trinity in $dest_dir..."
    if ! curl -fL --proto '=https' --proto-redir '=https' --max-time 300 \
        -o "$dest" "$url"; then
        warn "XPq4: download non riuscito ($url)"
        return 1
    fi
    chmod 0755 "$dest" 2>/dev/null || true
    ok "XPq4 salvato in: $dest"
    info "XPq4 non si installa da icewm: entra nella sessione Trinity,"
    info "apri la cartella 'INSTALLER XPQ4' sul Desktop e avvia il file."
    return 0
}

configure_grub_timeout() {
    local grub_cmd=""
    # Opt-in esplicito (default No): GRUB_TIMEOUT=1 con backup del file
    # originale. Senza GRUB o senza update-grub non tocca nulla.
    [ "${ENABLE_GRUB_1S:-0}" -eq 1 ] || {
        info "GRUB: timeout invariato."
        return 0
    }
    if [ ! -r /etc/default/grub ]; then
        warn "GRUB: /etc/default/grub non trovato, timeout invariato."
        return 0
    fi
    if grep -Eq '^GRUB_TIMEOUT=1$' /etc/default/grub; then
        ok "GRUB: timeout gia' a 1 secondo."
        return 0
    fi
    backup_file /etc/default/grub "system/grub.default"
    if [ ! -e "$BACKUP_DIR/system/grub.default" ]; then
        warn "GRUB: backup di /etc/default/grub non riuscito, timeout invariato."
        return 1
    fi
    if sudo sed -i -E 's/^GRUB_TIMEOUT=.*/GRUB_TIMEOUT=1/' /etc/default/grub; then
        grep -Eq '^GRUB_TIMEOUT=' /etc/default/grub ||
            printf 'GRUB_TIMEOUT=1\n' | sudo tee -a /etc/default/grub >/dev/null
        grub_cmd="$(grub_update_cmd)"
        if [ -n "$grub_cmd" ]; then
            if sudo "$grub_cmd" >/dev/null 2>&1; then
                ok "GRUB: attesa ridotta a 1 secondo."
            else
                warn "GRUB: update-grub ha segnalato errori; controlla 'sudo $grub_cmd'."
            fi
        else
            warn "GRUB: update-grub non disponibile; esegui 'sudo update-grub' a mano."
        fi
    else
        warn "GRUB: modifica di /etc/default/grub non riuscita."
    fi
}

install_battery_addons() {
    # Addon batteria per Firefox e Chromium in Cage: HUD nella pagina con
    # percentuale, stato e durata stimata, dato letto dal native host.
    local src="$REPO_DIR/addons/battery-hud"
    local share=/usr/share/icewm-q4os/battery-hud
    local host=/usr/local/libexec/icewm-q4os/battery-host
    local ff_nm=/usr/lib/mozilla/native-messaging-hosts
    local chrome_id xpi tmpdir dir
    [ -f "$src/content.js" ] || return 0
    log "Installazione addon batteria (Firefox/Chromium)..."
    sudo install -d -m 0755 "$share/firefox" "$share/chromium"
    for name in content.js background.js newtab.js newtab.html; do
        sudo install -m 0644 "$src/$name" "$share/firefox/$name"
        sudo install -m 0644 "$src/$name" "$share/chromium/$name"
    done
    sudo install -m 0644 "$src/manifest.firefox.json" "$share/firefox/manifest.json"
    sudo install -m 0644 "$src/manifest.chromium.json" "$share/chromium/manifest.json"
    sudo install -d -m 0755 /usr/local/libexec/icewm-q4os
    sudo install -m 0755 "$REPO_DIR/scripts/battery-native-host" "$host"
    # Native messaging: Firefox.
    sudo install -d -m 0755 "$ff_nm"
    printf '%s\n' \
        '{"name":"icewm_q4os_battery","description":"Batteria icewm-q4os",'\
        '"path":"'"$host"'","type":"stdio",'\
        '"allowed_extensions":["icewm-q4os-battery@reverseloop.dev"]}' |
        sudo tee "$ff_nm/icewm_q4os_battery.json" >/dev/null
    # Native messaging: Chromium/Chrome. L'ID di un'estensione caricata da
    # cartella deriva dal percorso assoluto.
    chrome_id="$(python3 -c 'import hashlib,sys; h=hashlib.sha256(sys.argv[1].encode()).hexdigest()[:32]; print("".join(chr(97+int(c,16)) for c in h))' "$share/chromium" 2>/dev/null || true)"
    if [ -n "$chrome_id" ]; then
        for dir in /etc/chromium/native-messaging-hosts /etc/opt/chrome/native-messaging-hosts; do
            sudo install -d -m 0755 "$dir"
            printf '%s\n' \
                '{"name":"icewm_q4os_battery","description":"Batteria icewm-q4os",'\
                '"path":"'"$host"'","type":"stdio",'\
                '"allowed_origins":["chrome-extension://'"$chrome_id"'/"]}' |
                sudo tee "$dir/icewm_q4os_battery.json" >/dev/null
        done
    fi
    # XPI di distribuzione per Firefox (ESR e release): niente firma AMO.
    tmpdir="$(mktemp -d)"
    xpi="$tmpdir/icewm-q4os-battery@reverseloop.dev.xpi"
    ( cd "$share/firefox" && python3 - "$xpi" <<'PY'
import os, sys, zipfile
out = sys.argv[1]
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as zf:
    for name in ("manifest.json", "content.js", "background.js",
                 "newtab.html", "newtab.js"):
        zf.write(name, name)
PY
    ) || warn "Addon Firefox: creazione XPI non riuscita."
    if [ -s "$xpi" ]; then
        for dir in /usr/lib/firefox-esr/browser/extensions /usr/lib/firefox/browser/extensions; do
            if [ -d "$(dirname "$dir")" ]; then
                sudo install -d -m 0755 "$dir"
                sudo install -m 0644 "$xpi" "$dir/"
            fi
        done
        ok "Addon Firefox installato (distribuzione)."
    fi
    rm -rf "$tmpdir"
    # Ubuntu/Debian: prefs di sistema, cosi' l'addon non firmato si carica.
    for dir in /etc/firefox-esr/syspref /etc/firefox/syspref; do
        if [ -d "$dir" ]; then
            printf '%s\n' \
                'pref("xpinstall.signatures.required", false);' \
                'pref("extensions.autoDisableScopes", 0);' |
                sudo tee "$dir/icewm-q4os-battery.js" >/dev/null
        fi
    done
    ok "Addon Chromium pronto in $share/chromium (ID $chrome_id)."
}

configure_bluetooth_policy() {
    # La scelta vive in /var/lib/icewm-q4os/bluetooth e viene riapplicata da
    # regola udev + servizio di boot (dopo systemd-rfkill e bluetooth.service).
    # Helper, regola e unit si installano SEMPRE, anche senza adattatore ora:
    # un dongle USB puo' comparire dopo, o su un'altra macchina.
    local helper=/usr/local/libexec/icewm-q4os/bluetooth-state
    local state_file=/var/lib/icewm-q4os/bluetooth
    local rule=/etc/udev/rules.d/70-icewm-q4os-bluetooth.rules
    local unit=/etc/systemd/system/icewm-q4os-bluetooth.service
    local migrated="" saved=""
    sudo install -d -m 0755 /usr/local/libexec/icewm-q4os
    sudo install -m 0755 "$REPO_DIR/scripts/bluetooth-state" "$helper"
    sudo install -d -m 0755 /etc/udev/rules.d
    printf '%s\n' \
        'ACTION=="add", SUBSYSTEM=="rfkill", ATTR{type}=="2", RUN+="/usr/local/libexec/icewm-q4os/bluetooth-state apply"' |
        sudo tee "$rule" >/dev/null
    sudo udevadm control --reload-rules >/dev/null 2>&1 || true
    printf '%s\n' \
        '[Unit]' \
        'Description=Applica la scelta Bluetooth salvata da icewm-q4os' \
        'After=systemd-rfkill.service bluetooth.service' \
        'Wants=bluetooth.service' \
        '' \
        '[Service]' \
        'Type=oneshot' \
        'ExecStart=/usr/local/libexec/icewm-q4os/bluetooth-state wait' \
        '' \
        '[Install]' \
        'WantedBy=multi-user.target' |
        sudo tee "$unit" >/dev/null
    sudo systemctl daemon-reload >/dev/null 2>&1 || true
    sudo systemctl enable icewm-q4os-bluetooth.service >/dev/null 2>&1 ||
        warn "Bluetooth: servizio di boot non abilitato."
    if [ ! -d /sys/class/bluetooth ] ||
        [ -z "$(ls -A /sys/class/bluetooth 2>/dev/null || true)" ]; then
        if ! sudo test -s "$state_file"; then
            sudo "$helper" set off >/dev/null 2>&1 || true
        fi
        info "Bluetooth: nessun adattatore ora; scelta salvata per quando comparira'."
        return 0
    fi
    if ! command -v rfkill >/dev/null 2>&1 &&
        [ ! -x /usr/sbin/rfkill ] && [ ! -x /sbin/rfkill ]; then
        if ! sudo test -s "$state_file"; then
            sudo "$helper" set off >/dev/null 2>&1 || true
        fi
        warn "Bluetooth: rfkill non disponibile, scelta salvata ma non applicata."
        return 0
    fi
    sudo systemctl unmask bluetooth.service systemd-rfkill.service systemd-rfkill.socket >/dev/null 2>&1 || true
    sudo systemctl enable systemd-rfkill.socket >/dev/null 2>&1 ||
        systemctl is-active --quiet systemd-rfkill.socket ||
        warn "Bluetooth: systemd-rfkill.socket non attivo."
    if sudo test -s "$state_file"; then
        sudo "$helper" apply >/dev/null 2>&1 || true
        ok "Bluetooth: scelta utente salvata ($(sudo cat "$state_file")), applicata anche al riavvio."
        return 0
    fi
    saved="$(sudo sh -c 'cat /var/lib/systemd/rfkill/*bluetooth* 2>/dev/null' |
        awk -F: '{print $NF}' | tr -d '[:space:]' | tail -n1)"
    case "$saved" in
        1) migrated=off ;;
        0) migrated=on ;;
    esac
    if [ "$migrated" = on ]; then
        if sudo "$helper" set on; then
            ok "Bluetooth: acceso, scelta salvata e applicata al riavvio."
        else
            warn "Bluetooth: salvataggio dello stato non riuscito."
        fi
    else
        if sudo "$helper" set off; then
            ok "Bluetooth: spento di default (accendilo da TOOL reverseloop > Bluetooth)."
        else
            warn "Bluetooth: soft-block non riuscito, stato invariato."
        fi
    fi
    sudo udevadm trigger --subsystem-match=rfkill --action=add >/dev/null 2>&1 || true
}

configure_keyboard() {
    local env_file="$CONFIG/icewm/environment" tmp
    mkdir -p "$CONFIG/icewm"
    tmp="$(mktemp)"
    if [ -r "$env_file" ]; then
        grep -v -E '^XKB_DEFAULT_(LAYOUT|OPTIONS)=' "$env_file" > "$tmp" || true
    fi
    printf 'XKB_DEFAULT_LAYOUT=%s\n' "$XKB_LAYOUT" >> "$tmp"
    if [ -n "$XKB_OPTIONS" ]; then
        printf 'XKB_DEFAULT_OPTIONS=%s\n' "$XKB_OPTIONS" >> "$tmp"
    fi
    install -m 0644 "$tmp" "$env_file"
    rm -f "$tmp"

    # Layout di login/console/X11: utile per TDM, SDDM e console.
    backup_file /etc/default/keyboard "system/keyboard"
    if command -v localectl >/dev/null 2>&1 && [ -d /run/systemd/system ]; then
        sudo localectl set-keyboard-layout "$XKB_PRIMARY" >/dev/null 2>&1 || true
    fi
    if [ -r /etc/default/keyboard ]; then
        if sudo grep -q '^XKBLAYOUT=' /etc/default/keyboard; then
            sudo sed -i "s|^XKBLAYOUT=.*|XKBLAYOUT=\"$XKB_PRIMARY\"|" /etc/default/keyboard
        else
            printf 'XKBLAYOUT="%s"\n' "$XKB_PRIMARY" | sudo tee -a /etc/default/keyboard >/dev/null
        fi
    fi
    # SDDM gira su X11 e legge la tastiera da xorg.conf.d: fallback se
    # localectl non ha scritto il file (garantisce IT/lingua scelta al login).
    local greeter_xkb="/etc/X11/xorg.conf.d/00-keyboard.conf"
    if [ -f "$greeter_xkb" ] && grep -q 'Identifier "system-keyboard"' "$greeter_xkb" 2>/dev/null; then
        if sudo grep -q 'Option "XkbLayout"' "$greeter_xkb"; then
            sudo sed -i "s|Option \"XkbLayout\".*|Option \"XkbLayout\" \"$XKB_PRIMARY\"|" "$greeter_xkb"
        else
            sudo tee "$greeter_xkb" >/dev/null <<EOF
Section "InputClass"
    Identifier "system-keyboard"
    MatchIsKeyboard "on"
    Option "XkbLayout" "$XKB_PRIMARY"
EndSection
EOF
            sudo chmod 0644 "$greeter_xkb"
        fi
    else
        sudo install -d -m 0755 /etc/X11/xorg.conf.d
        sudo tee "$greeter_xkb" >/dev/null <<EOF
Section "InputClass"
    Identifier "system-keyboard"
    MatchIsKeyboard "on"
    Option "XkbLayout" "$XKB_PRIMARY"
EndSection
EOF
        sudo chmod 0644 "$greeter_xkb"
        info "Tastiera del login X11/SDDM: $XKB_PRIMARY"
    fi

    ok "Layout tastiera: $XKB_LAYOUT (login/console: $XKB_PRIMARY)"
}

configure_touchscreen() {
    local env_file="$CONFIG/icewm/environment"
    local marker="$CONFIG/icewm/touchscreen.enabled"
    local user_name="${USER:-$(id -un)}"

    if [ "$ENABLE_TOUCH" -ne 1 ]; then
        rm -f "$marker"
        return 0
    fi

    printf '1\n' > "$marker"
    chmod 0644 "$marker" 2>/dev/null || true

    # Scaling leggibile e input touch nei browser. GDK_SCALE resta 1
    # (GTK accetta solo interi): per i font si usa il tema del desktop.
    sed -i '/^QT_AUTO_SCREEN_SCALE_FACTOR=/d;/^QT_SCALE_FACTOR=/d;/^GDK_SCALE=/d;/^MOZ_USE_XINPUT2=/d' "$env_file"
    {
        printf 'QT_AUTO_SCREEN_SCALE_FACTOR=0\n'
        printf 'QT_SCALE_FACTOR=1.25\n'
        printf 'GDK_SCALE=1\n'
        printf 'MOZ_USE_XINPUT2=1\n'
    } >> "$env_file"

    # lisgd legge /dev/input/event* senza root se l'utente e' nel gruppo input.
    if id -nG "$user_name" 2>/dev/null | tr ' ' '\n' | grep -qx input; then
        info "Utente gia' nel gruppo input."
    elif sudo usermod -aG input "$user_name"; then
        info "Utente aggiunto al gruppo input: i gesti partono dal prossimo login."
    else
        warn "Impossibile aggiungere $user_name al gruppo input: i gesti touch non partiranno."
    fi

    # icewm-touch-tap inietta click e Esc via /dev/uinput. Di default e'
    # root:root 0600: diamo accesso al gruppo input (gia' usato per evdev).
    sudo install -d -m 0755 /etc/udev/rules.d
    printf '%s\n' \
        '# icewm-q4os: touch tap -> click destro / Esc' \
        'KERNEL=="uinput", GROUP="input", MODE="0660"' |
        sudo tee /etc/udev/rules.d/60-icewm-q4os-uinput.rules >/dev/null
    sudo udevadm control --reload-rules 2>/dev/null || true
    sudo udevadm trigger --name-match=uinput 2>/dev/null || true
    if [ -e /dev/uinput ]; then
        sudo chgrp input /dev/uinput 2>/dev/null || true
        sudo chmod 0660 /dev/uinput 2>/dev/null || true
    fi
    info "Touch: tap a 2 dita = destro, 3 dita = Esc (via uinput)."
}

# -----------------------------------------------------------------------------
# Installazione file condivisi
# -----------------------------------------------------------------------------
log "Installazione temi, template e script in $SHARE..."
mkdir -p "$SHARE/themes" "$SHARE/templates" "$SHARE/wallpapers" "$SHARE/scripts" "$SHARE/icons" "$SHARE/logo" "$BIN"
cp -a "$REPO_DIR/configs/themes/." "$SHARE/themes/"
for _skin in Nitrogen Windows11 win95-dark; do
    mkdir -p "$SHARE/themes/$_skin"
    cp -a "$REPO_DIR/configs/icewm/themes/$_skin/." "$SHARE/themes/$_skin/"
done
install -d "$SHARE/templates/icewm"
for _f in preferences menu keys startup winoptions theme; do
    install -m 0644 "$REPO_DIR/configs/icewm/$_f" "$SHARE/templates/icewm/$_f"
done
chmod 0755 "$SHARE/templates/icewm/startup"
install -m 0644 "$REPO_DIR/configs/gtk/settings.ini" "$SHARE/templates/gtk-settings.ini"
install -m 0755 "$REPO_DIR/scripts/generate-wallpapers.py" "$SHARE/scripts/generate-wallpapers.py"
install -m 0644 "$REPO_DIR/configs/logo/rl-dev.png" "$SHARE/logo/rl-dev.png"
install -m 0755 "$REPO_DIR/scripts/generate-icons.py" "$SHARE/scripts/generate-icons.py"
install -m 0755 "$REPO_DIR/scripts/generate-login-logo.py" "$SHARE/scripts/generate-login-logo.py"
install -m 0755 "$REPO_DIR/scripts/render-menu.py" "$SHARE/scripts/render-menu.py"
install -m 0644 "$REPO_DIR/scripts/i18n.py" "$SHARE/scripts/i18n.py"
install -m 0644 "$REPO_DIR/scripts/i18n.py" "$BIN/i18n.py"
install -d "$SHARE/i18n"
install -m 0644 "$REPO_DIR/scripts/i18n-en.json" "$SHARE/i18n/en.json"
install -m 0755 "$REPO_DIR/scripts/icewm-theme-apply" "$SHARE/scripts/icewm-theme-apply"
install -m 0755 "$REPO_DIR/scripts/icewm-sysinfo" "$SHARE/scripts/icewm-sysinfo"
install -m 0644 "$REPO_DIR/scripts/help.txt" "$SHARE/help.txt"

log "Generazione icone SVG coordinate ai tre temi..."
python3 "$REPO_DIR/scripts/generate-icons.py" --all \
    --themes-dir "$SHARE/themes" --output "$SHARE/icons" >/dev/null
ok "Icone generate in $SHARE/icons"
install -m 0644 "$REPO_DIR/VERSION" "$SHARE/VERSION"
install -m 0644 "$REPO_DIR/CHANGELOG.md" "$SHARE/CHANGELOG.md"
printf 'version=%s\ninstalled=%s\nrepo=%s\n' \
    "$(head -n1 "$REPO_DIR/VERSION" | tr -d '[:space:]')" \
    "$(date -Iseconds)" \
    "https://github.com/reverseloop-dev/icewm-q4os-32bit" > "$SHARE/version-info"

for helper in \
    icewm-theme-apply \
    icewm-theme-switcher \
    icewm-menu-editor \
    icewm-reload \
    icewm-generate-wallpapers \
    icewm-help \
    icewm-screenshot \
    icewm-zram \
    icewm-bluetooth \
    icewm-doctor \
    icewm-app-manager \
    icewm-update-check \
    icewm-update-copy \
    icewm-update-popup \
    icewm-update-run \
    icewm-update-gui \
    icewm-preferences \
    icewm-desktop \
    icewm-desktop-state \
    icewm-desktop-status \
    icewm-desktop-menu \
    icewm-power-menu \
    icewm-sysinfo \
    icewm-terminal \
    icewm-menu-watch \
    icewm-touchscreen \
    icewm-touch-tap \
    icewm-install-wizard \
    icewm-session-start
do
    install -m 0755 "$REPO_DIR/scripts/$helper" "$BIN/$helper"
done

# X11: niente scaling DPI universale. La risoluzione si gestisce con xrandr.
rm -f "$BIN/icewm-screen-scaler" "$BIN/icewm-screen-scaling" \
      "$APPDATA/icewm-screen-scaler.desktop" \
      "$APPDATA/icewm-screen-scaling.desktop" 2>/dev/null || true

# Migrazione: rimuove il vecchio YouTube leggero e gtk-pipe-viewer.
rm -f "$BIN/icewm-youtube" "$APPDATA/icewm-youtube.desktop"
sudo rm -f /usr/local/bin/gtk-pipe-viewer /usr/local/bin/pipe-viewer \
    /usr/share/applications/gtk-pipe-viewer.desktop \
    /usr/share/pixmaps/gtk-pipe-viewer.png 2>/dev/null || true
sudo rm -rf /usr/local/share/perl/*/WWW/PipeViewer* \
    /usr/local/share/man/man3/WWW::PipeViewer* 2>/dev/null || true
rm -rf "$HOME/.config/pipe-viewer"

# -----------------------------------------------------------------------------
# Configurazioni utente
# -----------------------------------------------------------------------------
log "Installazione configurazioni utente..."
ICEWM_HOME="$HOME/.icewm"
mkdir -p "$CONFIG/icewm" "$ICEWM_HOME" "$CONFIG/gtk-3.0" "$CONFIG/gtk-4.0" "$APPDATA"

if [ -d "$CONFIG/applications" ]; then
    for old_entry in "$CONFIG"/applications/icewm-*.desktop; do
        [ -f "$old_entry" ] || continue
        install -m 0644 "$old_entry" "$APPDATA/$(basename "$old_entry")"
        rm -f "$old_entry"
    done
    rmdir "$CONFIG/applications" 2>/dev/null || true
fi

# IceWM legge ~/.icewm. I temi restano intatti (Nitrogen: GPL-2, COPYING).
mkdir -p "$ICEWM_HOME/themes"
for _skin in Nitrogen Windows11 win95-dark; do
    rm -rf "$ICEWM_HOME/themes/$_skin"
    cp -a "$REPO_DIR/configs/icewm/themes/$_skin" "$ICEWM_HOME/themes/$_skin"
    chmod -R u+rwX "$ICEWM_HOME/themes/$_skin" 2>/dev/null || true
done
install -m 0644 "$REPO_DIR/configs/icewm/preferences" "$ICEWM_HOME/preferences"
install -m 0644 "$REPO_DIR/configs/icewm/menu" "$ICEWM_HOME/menu"
install -m 0644 "$REPO_DIR/configs/icewm/keys" "$ICEWM_HOME/keys"
install -m 0644 "$REPO_DIR/configs/icewm/winoptions" "$ICEWM_HOME/winoptions"
install -m 0755 "$REPO_DIR/configs/icewm/startup" "$ICEWM_HOME/startup"
printf 'Theme = "%s/default.theme"\n' "$(skin_dir "$WANT_SKIN")" > "$ICEWM_HOME/theme"
printf '%s\n' "$THEME" > "$CONFIG/icewm/theme-name"
printf '%s\n' "$WANT_SKIN" > "$CONFIG/icewm/skin-name"
printf '%s\n' "$WANT_TERMINAL" > "$CONFIG/icewm/terminal"
chmod 0644 "$CONFIG/icewm/theme-name" "$CONFIG/icewm/skin-name" "$CONFIG/icewm/terminal" 2>/dev/null || true

configure_keyboard
configure_touchscreen
configure_grub_timeout
if [ "${WANT_XPQ4:-0}" -eq 1 ]; then
    install_xpq4 || true
fi
configure_bluetooth_policy

install -m 0644 "$REPO_DIR/configs/gtk/settings.ini" "$CONFIG/gtk-3.0/settings.ini"
install -m 0644 "$REPO_DIR/configs/gtk/settings.ini" "$CONFIG/gtk-4.0/settings.ini"
install -m 0644 "$REPO_DIR/scripts/help.txt" "$CONFIG/icewm/help.txt"

# Voci desktop per i tool (compaiono in Fuzzel e nel menu)
cat > "$APPDATA/icewm-theme-switcher.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Cambia tema IceWM
Comment=Scegli tra blu, rosso tenue e verde salvia
Exec=$HOME/.local/bin/icewm-theme-switcher
Icon=preferences-desktop-theme
Terminal=false
Categories=Settings;
Keywords=icewm;tema;tema;colori;
EOF
cat > "$APPDATA/icewm-menu-editor.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Editor menu IceWM
Comment=Aggiungi o rimuovi applicazioni dal menu del tasto destro
Exec=$HOME/.local/bin/icewm-menu-editor
Icon=applications-system
Terminal=false
Categories=Settings;Utility;
Keywords=icewm;menu;applicazioni;
EOF
cat > "$APPDATA/icewm-help.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Aiuto IceWM
Comment=Scorciatoie, configurazione e soluzioni ai problemi
Exec=$HOME/.local/bin/icewm-help
Icon=help-browser
Terminal=false
Categories=Documentation;
Keywords=icewm;aiuto;scorciatoie;
EOF
cat > "$APPDATA/icewm-update-gui.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Controlli aggiornamenti script icewm-q4os
Comment=Controlla, abilita o disabilita gli avvisi di nuova versione
Exec=$HOME/.local/bin/icewm-update-gui
Icon=software-update-available
Terminal=false
Categories=Settings;System;
Keywords=icewm;aggiornamenti;versione;update;
EOF
cat > "$APPDATA/icewm-preferences.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Preferenze della scrivania IceWM
Comment=Tema, icone, tastiera, desktop e strumenti IceWM
Exec=$HOME/.local/bin/icewm-preferences
Icon=preferences-desktop
Terminal=false
Categories=Settings;
Keywords=icewm;preferenze;tema;tastiera;desktop;
EOF
cat > "$APPDATA/icewm-app-manager.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=App nel menu IceWM
Comment=Cerca app, tasto destro per preferiti e categorie
Exec=$HOME/.local/bin/icewm-app-manager
Icon=applications-system
Terminal=false
Categories=Settings;Utility;
Keywords=icewm;menu;preferiti;categorie;app;
EOF
cat > "$APPDATA/icewm-sysinfo.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Informazioni IceWM
Comment=Versione script, applicazioni, stato sessione e link repository
Exec=$HOME/.local/bin/icewm-terminal --run $HOME/.local/bin/icewm-sysinfo
Icon=help-about
Terminal=false
Categories=System;Documentation;
Keywords=icewm;informazioni;versione;repo;
EOF
cat > "$APPDATA/icewm-zram.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=ZRAM — Memoria compressa
Comment=Attiva, disattiva e monitora zram con indicatori grafici
Exec=$HOME/.local/bin/icewm-zram
Icon=utilities-system-monitor
Terminal=false
Categories=System;Settings;
Keywords=zram;ram;swap;memoria;prestazioni;
EOF
cat > "$APPDATA/icewm-doctor.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Diagnostica IceWM
Comment=Controlla e ripara configurazione, barra, menu e sessione Wayland
Exec=$HOME/.local/bin/icewm-terminal --run $HOME/.local/bin/icewm-doctor --fix
Icon=applications-system
Terminal=false
Categories=System;Settings;
Keywords=icewm;diagnostica;ripara;log;
EOF
chmod 0644 "$APPDATA/icewm-theme-switcher.desktop" \
          "$APPDATA/icewm-menu-editor.desktop" \
          "$APPDATA/icewm-help.desktop" \
          "$APPDATA/icewm-zram.desktop" \
          "$APPDATA/icewm-doctor.desktop" \
          "$APPDATA/icewm-app-manager.desktop" \
          "$APPDATA/icewm-update-gui.desktop" \
          "$APPDATA/icewm-preferences.desktop" \
          "$APPDATA/icewm-sysinfo.desktop"

# Collegamenti browser: uno normale per IceWM e uno "(cage)" a schermo intero.
create_browser_shortcuts() {
    local browser="$1" name="$2" cmd="$3" icon="${4:-$1}"
    case "$WANT_BROWSER" in
        "$browser"|both) ;;
        *) return 0 ;;
    esac
    if [ "$browser" = "firefox" ]; then
        # Nasconde la voce di sistema: nel menu restano solo le due voci
        # icewm-q4os (normale e cage), senza duplicati.
        cat >"$APPDATA/firefox-esr.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Firefox ESR
NoDisplay=true
EOF
    fi
    cat >"$APPDATA/$browser.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=$name
Comment=$name nella sessione IceWM
Exec=$cmd
Icon=$icon
Terminal=false
Categories=Network;WebBrowser;
Keywords=browser;web;$browser;
X-IceWM-Q4OS=true
EOF
}
create_browser_shortcuts chromium Chromium chromium
create_browser_shortcuts firefox "Firefox ESR" firefox-esr firefox-esr
rm -f "$APPDATA"/*-cage.desktop "$APPDATA/freetube.desktop" \
    "$APPDATA/gtk-pipe-viewer.desktop" "$APPDATA/icewm-youtube.desktop" 2>/dev/null || true

# -----------------------------------------------------------------------------
# Sfondi: copia quelli pre-generati (istantaneo), genera solo se mancano
# -----------------------------------------------------------------------------
mkdir -p "$SHARE/wallpapers"
missing_wallpapers=0
for _wall in nordic-cobalt muted-crimson sage-emerald; do
    [ -f "$REPO_DIR/configs/wallpapers/$_wall.png" ] || missing_wallpapers=1
done
if [ "$missing_wallpapers" -eq 0 ]; then
    log "Installazione dei tre sfondi pre-generati (2560x1440)..."
    for _wall in nordic-cobalt muted-crimson sage-emerald; do
        if cmp -s "$REPO_DIR/configs/wallpapers/$_wall.png" \
            "$SHARE/wallpapers/$_wall.png"; then
            continue
        fi
        install -m 0644 "$REPO_DIR/configs/wallpapers/$_wall.png" \
            "$SHARE/wallpapers/$_wall.png"
    done
    ok "Sfondi installati in $SHARE/wallpapers"
else
    log "Sfondi pre-generati mancanti: generazione locale (2560x1440)..."
    python3 "$REPO_DIR/scripts/generate-wallpapers.py" \
        --output "$SHARE/wallpapers" \
        --width 2560 --height 1440
    ok "Sfondi generati in $SHARE/wallpapers"
fi

# -----------------------------------------------------------------------------
# Applicazione tema e menu
# -----------------------------------------------------------------------------
log "Applicazione tema $(theme_label "$THEME")..."
ICEWM_Q4OS_SHARE="$SHARE" ICEWM_Q4OS_SKIP_LOGIN=1 \
    bash "$REPO_DIR/scripts/icewm-theme-apply" "$THEME" --no-reload --quiet
ok "Tema applicato."

log "Generazione menu dinamico..."
python3 "$SHARE/scripts/render-menu.py" --render
if [ -f "$CONFIG/icewm/menu" ]; then
    install -m 0644 "$CONFIG/icewm/menu" "$HOME/.icewm/menu"
fi
ok "Menu pronto."

# -----------------------------------------------------------------------------
# Sessione Wayland nel display manager
# -----------------------------------------------------------------------------
log "Registrazione sessione IceWM in /usr/share/xsessions..."
sudo install -d -m 0755 /usr/local/libexec/icewm-q4os
sudo install -m 0755 "$REPO_DIR/scripts/icewm-session-launch" \
    /usr/local/libexec/icewm-q4os/icewm-session
session_tmp="$(mktemp)"
cat > "$session_tmp" <<'EOF'
[Desktop Entry]
Name=IceWM
Comment=Desktop leggero X11 (icewm-q4os by reverseloop-dev)
Exec=/usr/local/libexec/icewm-q4os/icewm-session
TryExec=/usr/local/libexec/icewm-q4os/icewm-session
Type=Application
DesktopNames=IceWM
Keywords=x11;icewm;q4os;
EOF
sudo install -d -m 0755 /usr/share/xsessions
sudo install -m 0644 "$session_tmp" /usr/share/xsessions/icewm-q4os.desktop
rm -f "$session_tmp"
ok "Sessione disponibile: /usr/share/xsessions/icewm-q4os.desktop"

# Helper root (aggiornamenti e Bluetooth).
sudo install -m 0755 "$REPO_DIR/scripts/icewm-update-toggle" \
    /usr/local/libexec/icewm-q4os/update-toggle
sudo install -m 0755 "$REPO_DIR/scripts/bluetooth-state" \
    /usr/local/libexec/icewm-q4os/bluetooth-state

sudo install -d -m 0755 /etc/icewm-q4os
if [ ! -f /etc/icewm-q4os/update-check.enabled ]; then
    printf '1\n' | sudo tee /etc/icewm-q4os/update-check.enabled >/dev/null
    sudo chmod 0644 /etc/icewm-q4os/update-check.enabled
fi

if [ "$DM_NAME" = "tdm" ] || [ "$DM_NAME" = "tdm-trinity" ]; then
    info "TDM resta il display manager di Q4OS: scegli 'IceWM' al login."
    info "Se non compare, da console: startx /usr/local/libexec/icewm-q4os/icewm-session"
fi

# -----------------------------------------------------------------------------
# Ottimizzazioni memoria
# -----------------------------------------------------------------------------
if command -v zramctl >/dev/null 2>&1; then
    log "Configurazione zram (zstd, 50%, priorita' 100)..."
    backup_file /etc/default/zramswap "system/zramswap"
    sudo tee /etc/default/zramswap >/dev/null <<'EOF'
# Generato da icewm-q4os — https://github.com/reverseloop-dev/icewm-q4os-32bit
ALGO=zstd
PERCENT=50
PRIORITY=100
EOF

    if [ "$ENABLE_ZRAM" -eq 1 ]; then
        zram_started=0
        sudo modprobe zram >/dev/null 2>&1 || true
        if command -v systemctl >/dev/null 2>&1; then
            sudo systemctl enable --now zramswap.service >/dev/null 2>&1 || true
            if command -v zramctl >/dev/null 2>&1 && [ -n "$(zramctl 2>/dev/null)" ]; then
                zram_started=1
            elif [ -e /dev/zram0 ]; then
                zram_started=1
            else
                warn "zramswap.service non avviato: verifica con 'systemctl status zramswap'."
            fi
        else
            sudo modprobe zram && zram_started=1 || warn "modprobe zram fallito."
        fi
        if [ "$zram_started" -eq 1 ]; then
            ok "zram attivo e abilitato all'avvio."
        else
            warn "zram configurato ma non attivo; attivalo dal menu ZRAM."
        fi
    else
        if command -v systemctl >/dev/null 2>&1; then
            sudo systemctl disable --now zramswap.service >/dev/null 2>&1 || true
        fi
        ok "zram configurato ma non attivo (attivabile dal menu: ZRAM - memoria compressa)."
    fi
else
    warn "zramctl non disponibile: configurazione zram saltata."
fi

if [ "$ENABLE_SWAPPINESS" -eq 1 ]; then
    log "Configurazione parametri memoria (swappiness=$SWAPPINESS_VALUE)..."
    backup_file /etc/sysctl.d/99-icewm-performance.conf "system/99-icewm-performance.conf"
    {
        printf '# Generato da icewm-q4os — https://github.com/reverseloop-dev/icewm-q4os-32bit\n'
        printf '# zram: %s\n' "$([ "$ENABLE_ZRAM" -eq 1 ] && echo si || echo no)"
        printf 'vm.swappiness=%s\n' "$SWAPPINESS_VALUE"
        printf 'vm.vfs_cache_pressure=50\n'
        if [ "$ENABLE_ZRAM" -eq 1 ]; then
            printf 'vm.page-cluster=0\n'
        fi
    } | sudo tee /etc/sysctl.d/99-icewm-performance.conf >/dev/null
    if sudo sysctl -p /etc/sysctl.d/99-icewm-performance.conf >/dev/null 2>&1; then
        ok "Parametri memoria applicati."
    else
        sudo sysctl --system >/dev/null 2>&1 || warn "sysctl ha segnalato errori."
        warn "Verifica i parametri con: sysctl vm.swappiness vm.vfs_cache_pressure"
    fi
fi

# Il backup diventa "completo" solo ora: la retention non deve cancellare
# generazioni valide prima che questa sia stata verificata.
backup_finalize

# Opzioni persistenti: l'aggiornamento in-app le riusa invece dei default.
sudo install -d -m 0755 "$(dirname "$INSTALL_OPTIONS")"
sudo tee "$INSTALL_OPTIONS" >/dev/null <<EOF
SHELL=$WANT_SHELL
TERMINAL=$WANT_TERMINAL
MINIMAL=$MINIMAL
TOUCH=$ENABLE_TOUCH
LOOKSWITCHER=$WANT_LOOKSWITCHER
XPQ4=$WANT_XPQ4
ZRAM=$ENABLE_ZRAM
SWAPPINESS_ENABLED=$ENABLE_SWAPPINESS
SWAPPINESS_VALUE=$SWAPPINESS_VALUE
GRUB_TIMEOUT=$ENABLE_GRUB_1S
THEME=$THEME
SKIN=$WANT_SKIN
BROWSER=$WANT_BROWSER
QPDFVIEW=$WANT_QPDFVIEW
FREETUBE=$WANT_FREETUBE
KEYBOARD=$XKB_LAYOUT
EOF
sudo chmod 0644 "$INSTALL_OPTIONS"
mkdir -p "$CONFIG/icewm"
printf '%s\n' "$WANT_TERMINAL" >"$CONFIG/icewm/terminal"
chmod 0644 "$CONFIG/icewm/terminal" 2>/dev/null || true
if [ ! -f "$CONFIG/icewm/session-options.conf" ]; then
    cat >"$CONFIG/icewm/session-options.conf" <<'EOF'
# gestito da icewm-preferences
CLIPBOARD=1
BATTERY_INDICATOR=1
UPDATE_CHECK=1
EOF
    chmod 0644 "$CONFIG/icewm/session-options.conf" 2>/dev/null || true
fi

log "Esecuzione della diagnostica finale..."
if ! ICEWM_Q4OS_SHARE="$SHARE" bash "$REPO_DIR/scripts/icewm-doctor" --quiet; then
    warn "La diagnostica ha segnalato errori. Apri 'Diagnostica e ripara desktop' dal menu."
fi

# -----------------------------------------------------------------------------
# Verifica finale
# -----------------------------------------------------------------------------
log "Verifica finale..."
[ -x "$HOME/.icewm/startup" ] || die "startup IceWM non eseguibile."
[ -f "$CONFIG/icewm/terminal" ] || die "marker terminale mancante."
[ -x "$BIN/icewm-terminal" ] || die "icewm-terminal mancante."
[ -f "$SHARE/wallpapers/$THEME.png" ] || die "sfondo del tema mancante."
[ -f "$HOME/.icewm/menu" ] || die "menu IceWM mancante."
[ -f "$HOME/.icewm/preferences" ] || die "preferences IceWM mancante."
[ -f "$HOME/.icewm/theme" ] || die "skin IceWM non configurata."
[ -f "$SHARE/VERSION" ] || die "VERSION mancante."
[ -f "$SHARE/version-info" ] || die "version-info mancante."
[ -r "${XDG_DATA_HOME:-$HOME/.local/share}/icons/icewm-q4os/index.theme" ] || die "icon theme icewm-q4os mancante."
[ -x /usr/local/libexec/icewm-q4os/bluetooth-state ] || die "helper Bluetooth mancante."
[ -x /usr/local/libexec/icewm-q4os/icewm-session ] || die "wrapper sessione icewm mancante."
grep -q 'Exec=/usr/local/libexec/icewm-q4os/icewm-session' /usr/share/xsessions/icewm-q4os.desktop ||
    die "file sessione X11 non punta al wrapper."
[ -f "$APPDATA/icewm-preferences.desktop" ] || die "voci .desktop mancanti in $APPDATA."
for helper in icewm-theme-switcher icewm-menu-editor icewm-help icewm-reload icewm-screenshot icewm-zram icewm-bluetooth icewm-doctor icewm-app-manager icewm-update-check icewm-update-copy icewm-update-popup icewm-update-run icewm-update-gui icewm-preferences icewm-terminal icewm-menu-watch icewm-desktop icewm-desktop-state icewm-desktop-status icewm-desktop-menu icewm-power-menu icewm-sysinfo icewm-touchscreen icewm-touch-tap icewm-install-wizard; do
    [ -x "$BIN/$helper" ] || die "helper non eseguibile: $helper"
done
ok "Tutto in ordine."

# Dopo una rimozione (es. Chromium) il menu deve essere ricaricato subito.
if [ -n "${DISPLAY:-}" ] && pgrep -x icewm >/dev/null 2>&1 &&
    [ -x "$BIN/icewm-reload" ]; then
    ICEWM_Q4OS_SILENT=1 "$BIN/icewm-reload" >>"$STATE/session.log" 2>&1 ||
        warn "Ricarica desktop non riuscita: usa 'Ricarica menu e desktop'."
    ok "Desktop e menu ricaricati (app rimosse/aggiunte subito)."
fi

ZRAM_STATE="configurato ma non attivo"
if command -v zramctl >/dev/null 2>&1 && [ -n "$(zramctl 2>/dev/null)" ]; then
    ZRAM_STATE="attivo"
elif [ "$ENABLE_ZRAM" -eq 1 ]; then
    ZRAM_STATE="configurato, servizio non ancora attivo"
fi

cat <<EOF

${C_GREEN}${C_BOLD}Installazione completata.${C_RESET}

  Tema attivo ........ $(theme_label "$THEME") + $(skin_label "$WANT_SKIN")
  Desktop ............ IceWM X11 (taskbar nativa)
  Terminale .......... $([ "$WANT_TERMINAL" = "terminator" ] && echo "Terminator (evoluto, più risorse)" || echo "xterm (leggero, default)")
  Trinity ............ $([ "$WANT_LOOKSWITCHER" -eq 1 ] && echo "LookSwitcher installato (solo sessione Trinity)" || echo "invariato")
  Layout tastiera .... $XKB_LAYOUT (login: $XKB_PRIMARY)
  Touchscreen ........ $([ "$ENABLE_TOUCH" -eq 1 ] && echo "xinput + tap (se disponibile)" || echo "no")
  Display manager .... ${DM_NAME:-non rilevato}
  Login .............. sessioni X11 in /usr/share/xsessions
  Sfondi ............. $SHARE/wallpapers
  Menu ............... $HOME/.icewm/menu
  Preferite .......... $CONFIG/icewm/favorites.tsv
  zram ............... $ZRAM_STATE (pannello nel menu)
  swappiness ......... $([ "$ENABLE_SWAPPINESS" -eq 1 ] && echo "$SWAPPINESS_VALUE" || echo "invariato")
  Browser ............ $(browser_label "$WANT_BROWSER")$(
      case "$WANT_BROWSER" in
          chromium)
              if have chromium || have chromium-browser; then
                  echo " (uBlock Origin Lite, Privacy Badger, enhanced-h264ify)"
              fi ;;
          firefox)
              if have firefox-esr; then
                  echo " (uBlock Origin, Privacy Badger, enhanced-h264ify)"
              fi ;;
      esac
  )
  qpdfview ........... $(if have qpdfview; then echo "installato"; else echo "non installato"; fi)
  btop ............... $(if have btop; then echo "installato"; else echo "non installato"; fi)
  Backup ............. $BACKUP_DIR
  Log sessione ....... $STATE/session.log

${C_BOLD}Prossimi passi${C_RESET}
  1. Esci dalla sessione corrente.
  2. Al login Q4OS scegli la sessione ${C_BOLD}IceWM${C_RESET}.
     Se non compare: da console usa
       startx /usr/local/libexec/icewm-q4os/icewm-session
  3. Al primo avvio parte il desktop IceWM con la skin scelta e lo sfondo.
  4. Se qualcosa non va:
       icewm-doctor --fix

${C_BOLD}Da ricordare${C_RESET}
  Super+D .............. dmenu (launcher)
  Super+Invio .......... terminale scelto (xterm o Terminator)
  Tasto destro ......... menu completo + gestione app preferite
  Doppio clic sinistro . aiuto, scorciatoie e informazioni di sistema
  Tasto destro ......... ZRAM — memoria compressa (attiva/disattiva)
  Super+Shift+R ........ ricarica menu e desktop
  Super+Shift+T ........ cambia tema
  Super+Shift+H ........ aiuto completo
  icewm-doctor ......... controlli e riparazione

Se stai gia' usando icewm, applica subito le modifiche con:
  icewm-reload

EOF

printf '\n%s' "$C_CYAN"
printf '%s\n' '  .-----------------------------------------------------.'
printf '%s\n' '  |          created by reverseloop-dev                 |'
printf '%s\n' "  '-----------------------------------------------------'"
printf '%s\n' "$C_RESET"

trap - ERR
exit 0
