#!/usr/bin/env bash
# =============================================================================
#  validate.sh — controlli statici del progetto trinity-q4os 32-bit
#  Uso: bash scripts/validate.sh
# =============================================================================
set -uo pipefail
cd "$(dirname -- "${BASH_SOURCE[0]}")/.."

FAIL=0
check() { printf '\n[ check ] %s\n' "$*"; }
pass() { printf '[   ok  ] %s\n' "$*"; }
bad() { printf '[  FAIL ] %s\n' "$*"; FAIL=1; }

check "sintassi Bash"
for f in install.sh bootstrap.sh scripts/make-checksums scripts/validate.sh; do
    if bash -n "$f" 2>/dev/null; then pass "$f"; else bad "$f"; fi
done

check "sintassi Python"
if python3 -m py_compile scripts/generate-wallpapers.py; then pass "generate-wallpapers.py"; else bad "generate-wallpapers.py"; fi
rm -rf scripts/__pycache__

check "script solo Trinity"
if grep -q 'Trinity non rilevato' install.sh &&
    grep -q 'starttde' install.sh &&
    grep -q 'kwinrc' install.sh &&
    grep -q 'ksmserverrc' install.sh; then
    pass "install.sh modifica solo la sessione Trinity"
else
    bad "controlli Trinity mancanti"
fi
if grep -qE 'icewm-session|Nitrogen|configs/icewm|icewm-theme' install.sh; then
    bad "install.sh contiene ancora componenti IceWM"
else
    pass "solo il flag di pulizia --remove-icewm"
fi

check "browser, add-on, XPq4, LookSwitcher"
for s in 'falkon' 'netsurf-gtk' 'firefox-esr' 'uBlock0@raymondhill.net' \
    'jid1-MnnxcxisBPnSXQ@jetpack' 'enhanced-h264ify' 'setup_xpq4-trinity' \
    'lookswitcher'; do
    if grep -q -- "$s" install.sh; then pass "$s"; else bad "mancante: $s"; fi
done

check "memoria: zram e swappiness"
for s in 'ALGO=lz4' 'PERCENT=50' 'vm.swappiness' 'vfs_cache_pressure'; do
    if grep -q -- "$s" install.sh; then pass "$s"; else bad "mancante: $s"; fi
done

check "asset grafici"
for f in configs/logo/rl-dev.png configs/wallpapers/nordic-cobalt.png \
    configs/wallpapers/muted-crimson.png configs/wallpapers/sage-emerald.png; do
    [ -s "$f" ] && pass "$f" || bad "mancante: $f"
done

check "add-on YouTube"
for f in configs/firefox/youtube-360/manifest.json \
    configs/firefox/youtube-360/content.js configs/firefox/youtube-360/page.js; do
    [ -s "$f" ] && pass "$f" || bad "mancante: $f"
done

check "versione"
VERSION_TXT="$(head -n1 VERSION | tr -d '[:space:]')"
if [ -n "$VERSION_TXT" ] && grep -q "$VERSION_TXT" CHANGELOG.md; then
    pass "VERSION $VERSION_TXT in CHANGELOG"
else
    bad "VERSION non presente in CHANGELOG"
fi

check "README"
if grep -q '254 MB' README.md && grep -q 'Falkon' README.md &&
    grep -q '254 MB' README.en.md; then
    pass "README IT/EN aggiornati"
else
    bad "README incompleti"
fi

check "SHA256SUMS"
if [ -s SHA256SUMS ] && [ -s bootstrap.sh ]; then
    manifest="$(sha256sum SHA256SUMS | cut -d' ' -f1)"
    anchor="$(sed -n 's/^MANIFEST_SHA256="\(.*\)"/\1/p' bootstrap.sh | head -n1)"
    if [ "$manifest" = "$anchor" ]; then
        pass "ancora SHA256SUMS valida"
    else
        bad "SHA256SUMS non corrisponde all'ancora di bootstrap.sh"
    fi
else
    bad "SHA256SUMS o bootstrap.sh mancanti"
fi

if [ "$FAIL" -eq 0 ]; then
    printf '\nValidazione completata: tutto ok.\n'
    exit 0
fi
printf '\nValidazione FALLITA.\n'
exit 1
