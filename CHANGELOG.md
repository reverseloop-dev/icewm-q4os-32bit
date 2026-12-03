# Changelog — trinity-q4os 32-bit

Tutte le modifiche importanti del progetto. Formato ispirato a Keep a Changelog.

## [2.0.0-trinity-test1] — solo Trinity, ottimizzazione 254 MB

- **Cambio di prodotto**: rimosso l'installer IceWM. Lo script modifica solo
  la sessione **Trinity/Q4OS già installata**.
- Browser: **Falkon** e **NetSurf**; opzionale **Firefox ESR** con
  **uBlock Origin**, **Privacy Badger**, **enhanced-h264ify** e YouTube 360p.
- Falkon: AdBlock con EasyList/EasyPrivacy e liste uBlock Origin.
- **zram lz4** 50%, priorità 100; `swappiness=100`, `vfs_cache_pressure=50`.
- **Trinity estrema**: compositing ed effetti off, desktop senza icone,
  niente ripristino sessione, trim di klipper/kaccess/kmix/artsd/kdeconnect/
  welcome-screen, UI rete opzionale.
- **Fix schermo blu**: avvio forzato di kicker via hook in `starttde`,
  splash Q4OS disattivato, sfondo in `[Desktop0]` con fallback `feh`.
- **XPq4** e **LookSwitcher** portati dallo script labwc-q4os.
- journald volatile, timer e servizi opzionali disattivati.
- Sfondi aggiornati con logo **32bit-q4os rebirth**.
- Login predefinito: **Trinity**.

## [1.0.0-icewm-test1] — port IceWM X11 32-bit

- Conversione sperimentale da labwc-q4os a IceWM X11 i386.
- Skin Nitrogen, Windows 11 e win95-dark; browser Chromium/Firefox/NetSurf.
- Sessione X11 in `/usr/share/xsessions/icewm-q4os.desktop`.
- Profilo `--minimal` e ottimizzazioni zram/swappiness.

## [1.28.12]
