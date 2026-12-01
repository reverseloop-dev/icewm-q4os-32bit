# Piano Trinity 254 MB — prestazioni, bug e velocità

Misura reale sulla VM Q4OS i386 (237 MB visibili, zram/swap attivi):

| Voce | Prima |
|---|---|
| RAM usata a idle | **129 MB** |
| Swap usato | **107 MB** |
| Processi > 8 MB | nm-applet 16, Xorg 14, tdenetworkmanager 13, kdesktop 12, kicker 12, knotify 10, kded 10, kmix 10, welcome 10, polkit 9, ksmserver 9, kdesktop_lock 8, kdeconnectd 8, twin 8, klipper 8, artsd 8, kaccess 7 |

Obiettivo: **< 90 MB usati a idle**, meno swap e apertura browser più rapida.

## P0 — RAM della sessione

1. Compositing/effetti Twin off (`kwinrc`).
2. Sessione vuota: niente ripristino applicazioni (`ksmserverrc loginMode=emptySession`).
3. Desktop senza icone; sfondo statico.
4. Trim dopo il login: `klipper`, `kaccess`, `kmix`, `artsd`, `kdeconnectd`,
   `welcome-screen`, `tdecryptocardwatcher`.
5. UI rete off di default: `nm-applet` + `tdenetworkmanager` (~29 MB insieme);
   configurazione con `nmcli`/`nmtui`, riattivabile con `--keep-network-ui`.

## P0 — Memoria di sistema

1. zram **lz4** 50% priorità 100 (meno CPU di zstd sul Presario).
2. `vm.swappiness=100`, `vm.vfs_cache_pressure=50`.
3. `vm.dirty_ratio=20`, `dirty_background_ratio=5`, `min_free_kbytes=4096`.
4. journald volatile, 12 MB.
5. Disattivazione timer/servizi opzionali: ModemManager, cups-browsed,
   packagekit, apt-daily, man-db, e2scrub.

## P1 — Navigazione

| Browser | Motore | Add-on | RAM |
|---|---|---|---|
| Falkon 22.12 | QtWebEngine 5.15 / Chromium 87 | AdBlock + EasyPrivacy + filtri uBlock | media |
| NetSurf 3.10 | motore proprio | nessuno | minima |
| Firefox ESR 153 | Gecko moderno | uBlock Origin, Privacy Badger, enhanced-h264ify, YouTube 360p | alta |

- Falkon: AdBlock attivo, liste aggiornabili in
  `~/.config/falkon/profiles/default/adblock/`.
- Firefox ESR: policy distribuita + XPI in
  `/usr/share/firefox-esr/distribution/extensions/`.
- YouTube: 360p e `enhanced-h264ify` per ridurre decodifica e CPU; su Falkon
  la qualità resta manuale perché non accetta estensioni Chromium.
- Preferito DuckDuckGo; niente sync/telemetria.

## P1 — XPq4 e LookSwitcher

- XPq4: download `setup_xpq4-trinity_5.6-a1.qsi` sul Desktop e avvio GUI.
- LookSwitcher: pacchetto `lookswitcher-trinity`/`lookswitcher` dal repo Q4OS.

## P2 — Bug noti da verificare

1. `kwriteconfig` deve scrivere in `$TDEHOME/share/config` anche da SSH.
2. `tdenetworkmanager` ha il nome processo troncato: usare match non esatto.
3. `artsd` può ripartire se un'app usa aRts: PulseAudio resta il default.
4. Dopo un aggiornamento Q4OS i file `/etc/xdg/autostart` possono tornare:
   il trim resta attivo a ogni login.
5. Falkon con molte schede va in swap: una scheda YouTube + una leggera.

## Verifica

1. `free -m` e `ps -eo rss,comm --sort=-rss` a idle.
2. Apertura Falkon su DuckDuckGo e YouTube 360p.
3. Firefox ESR: `about:debugging`/`about:policies` con i 3 add-on attivi.
4. Login TDM: sessione predefinita Trinity.
5. Rollback: `~/.local/state/trinity-q4os/backups/<data>/`.
