#!/usr/bin/env bash
# =============================================================================
#  validate.sh — controlli statici per icewm-q4os-32bit
#  Non installa nulla, non tocca la HOME reale.
# =============================================================================
set -Eeuo pipefail
REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"

fail=0
check() { printf '[ check ] %s\n' "$*"; }
pass()  { printf '[   ok  ] %s\n' "$*"; }
bad()   { printf '[  FAIL ] %s\n' "$*" >&2; fail=1; }

# 1. Sintassi Bash
check "sintassi Bash"
while IFS= read -r -d '' file; do
    head -n1 "$file" | grep -qE 'bash|/sh' || continue
    if bash -n "$file"; then pass "$file"; else bad "bash -n $file"; fi
done < <(find . -path ./.git -prune -o -type f \( -name '*.sh' -o -path './scripts/*' -o -name 'bootstrap.sh' \) -print0)

# 2. Sintassi Python
check "sintassi Python"
PYCACHE="$(mktemp -d)"
if PYTHONPYCACHEPREFIX="$PYCACHE" python3 -m py_compile \
    scripts/render-menu.py scripts/generate-icons.py scripts/generate-wallpapers.py \
    scripts/generate-login-logo.py scripts/icewm-zram scripts/icewm-bluetooth \
    scripts/icewm-app-manager scripts/icewm-preferences scripts/icewm-install-wizard \
    scripts/icewm-menu-watch scripts/icewm-update-gui \
    scripts/icewm-touch-tap scripts/i18n.py; then
    pass "py_compile"
else
    bad "py_compile"
fi
rm -rf "$PYCACHE"

# 3. Tema Nitrogen e config IceWM
check "tema Nitrogen e configurazione IceWM"
for f in configs/icewm/preferences configs/icewm/menu configs/icewm/keys \
         configs/icewm/startup configs/icewm/winoptions configs/icewm/theme \
         configs/icewm/themes/Nitrogen/default.theme configs/icewm/themes/Nitrogen/COPYING; do
    [ -s "$f" ] || bad "mancante: $f"
done
if [ -d configs/icewm/themes/Nitrogen ] &&
    [ "$(find configs/icewm/themes/Nitrogen -name '*.xpm' | wc -l)" -gt 20 ]; then
    pass "Nitrogen: default.theme, COPYING e XPM"
else
    bad "Nitrogen incompleto"
fi
if [ -s configs/icewm/themes/win95-dark/default.theme ] &&
    [ "$(find configs/icewm/themes/win95-dark -name '*.xpm' | wc -l)" -ge 11 ]; then
    pass "win95-dark: default.theme e XPM"
else
    bad "win95-dark incompleto"
fi

# 4. Installer: IceWM X11, i386, niente stack Wayland/Cage
check "installer X11/i386"
if grep -q 'IS_I386=1' install.sh &&
    grep -q 'LOW_RAM=1' install.sh &&
    grep -q 'ICEWM_Q4OS_MEM_TOTAL_KB' install.sh &&
    grep -q 'FreeTube non offre pacchetti i386' install.sh &&
    ! grep -qE '^\s*(labwc|waybar|fuzzel|swaybg|mako-notifier|wlogout|cage|xwayland)\s*$' install.sh &&
    ! grep -q 'install_cage_helper || true' install.sh; then
    pass "installer: i386, RAM, FreeTube disattivato, niente cage"
else
    bad "installer: controlli i386/X11 incompleti"
fi

# 5. Pacchetti Wayland assenti dal core
check "pacchetti X11"
if sed -n '/^CORE_PKGS=(/,/^)/p' install.sh | grep -qE '^\s*(icewm|dmenu|feh|scrot|xterm|dunst)\s*$'; then
    pass "CORE_PKGS contiene IceWM/X11"
else
    bad "CORE_PKGS non contiene i pacchetti X11 attesi"
fi

# 6. Sessione X11
check "sessione X11"
if grep -q '/usr/share/xsessions/icewm-q4os.desktop' install.sh &&
    grep -q 'Exec=/usr/local/libexec/icewm-q4os/icewm-session' install.sh &&
    grep -q 'exec icewm-session' scripts/icewm-session-launch; then
    pass "xsessions + wrapper icewm-session"
else
    bad "sessione X11 non registrata"
fi

# 7. Menu IceWM
check "menu IceWM"
TMP="$(mktemp -d)"
if HOME="$TMP" XDG_CONFIG_HOME="$TMP/.config" XDG_DATA_HOME="$TMP/.local/share" \
    python3 scripts/render-menu.py --render >/dev/null &&
    grep -q '^prog ' "$TMP/.config/icewm/menu" &&
    ! grep -q '<openbox_menu>\|<item ' "$TMP/.config/icewm/menu"; then
    pass "render-menu.py produce formato IceWM"
else
    bad "render-menu.py non produce formato IceWM"
fi
rm -rf "$TMP"

# 8. README test + Plop
check "README crash test e Plop"
if grep -q 'TEST TEST TEST' README.md &&
    grep -q 'plop.at/en/bootmanager/download.html' README.md &&
    grep -q 'Compaq Presario 700' README.md; then
    pass "README: TEST, Presario 700, Plop"
else
    bad "README: mancano TEST/Presario/Plop"
fi

# 9. VERSION / CHANGELOG
check "VERSION"
version="$(head -n1 VERSION | tr -d '[:space:]')"
if [ -n "$version" ] && grep -q "## \[$version\]" CHANGELOG.md; then
    pass "VERSION $version in CHANGELOG"
else
    bad "VERSION/CHANGELOG incoerenti"
fi

# 10. SHA256SUMS
check "SHA256SUMS"
if [ -f SHA256SUMS ] && sha256sum -c --strict --quiet SHA256SUMS >/dev/null 2>&1; then
    pass "SHA256SUMS valido"
else
    bad "SHA256SUMS non valido (esegui scripts/make-checksums)"
fi

if [ "$fail" -ne 0 ]; then
    printf '\nValidazione FALLITA.\n' >&2
    exit 1
fi
printf '\nValidazione completata: tutto ok.\n'
