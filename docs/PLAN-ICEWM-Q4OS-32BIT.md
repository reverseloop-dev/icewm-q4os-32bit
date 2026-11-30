# Piano di conversione: icewm-q4os-32bit

## Obiettivo e decisioni vincolanti

Convertire la copia di `labwc-q4os` v1.28.12 in una sessione **IceWM X11** per Q4OS basic i386, con profilo automatico conservativo per il Compaq Presario 700 (254 MB RAM). Conservare installer, backup/ripristino, wizard, preferenze, temi, sfondi, icone, menu, gestione app, doctor, aggiornamenti, zram, audio, Bluetooth, touchscreen e utilità Q4OS/Trinity che funzionano su i386.

Decisioni:

- IceWM usa il proprio taskbar/menu; niente Waybar o pannello aggiuntivo residente.
- Tema obbligatorio: `configs/icewm/themes/Nitrogen`, installato senza alterare gli XPM e con `COPYING` GPL-2 conservato.
- Stack X11 minimo: `icewm`, `xinit`/Xorg quando mancanti, `dmenu`, `dunst` opzionale, `feh`, `scrot`, `slock`, `x11-utils`, `x11-xserver-utils`, `xdotool`, `wmctrl`, `lxpolkit`, `pcmanfm` e terminale X11 leggero.
- **Non usare `foot` come terminale X11**: è un terminale Wayland. Per il profilo minimo preferire `xterm`; aggiungere un altro terminale solo se verificato disponibile i386.
- Rimuovere Cage e la catena Cage/HUD/FreeTube-Cage. FreeTube ufficiale non ha build i386; non offrire né scaricare il `.deb` amd64. Noctalia è escluso. Browser normali e le altre estensioni i386 restano selezionabili.
- Non installare SDDM per ottenere X11: preservare TDM/Q4OS, registrare IceWM nella sessione X11 e offrire avvio da TTY come fallback.
- Rilevare la RAM e scegliere `minimal` sotto una soglia documentata e configurabile (default consigliato: ≤512 MiB); 254 MB deve sempre attivare il profilo minimo. Le feature non compatibili si disattivano, non si installano e poi si lasciano rotte.

## 1. Inventario e sostituzione X11

Percorsi originali rilevati in `configs/`, `scripts/`, `tools/` e `install.sh`. La conversione deve cercare ogni invocazione, non solo sostituire i nomi.

| Feature / componente attuale | Riferimenti nel repo | Sostituzione X11 / decisione | Note e rischio |
|---|---|---|---|
| Waybar | `configs/waybar/{config.jsonc,style.css.in}`, funzioni installer di setup e `scripts/labwc-session-start`, preferenze | Taskbar IceWM: orologio, workspaces, finestre, tray e batteria integrata se supportata dal pacchetto; impostazioni in `~/.icewm/preferences` e `toolbar` | Non avviare pannello esterno; verificare batteria/APM nell'IceWM i386 di Q4OS. |
| Fuzzel | `configs/fuzzel/fuzzel.ini.in`, `scripts/labwc-fuzzel-apps`, menu editor, `render-menu.py` | `dmenu`/`dmenu_run` per ricerca rapida; menu IceWM generato da file `.desktop` mantiene categorie, icone e preferiti | `dmenu` non mostra icone/categorie. Non perdere queste funzioni nel menu completo e nell'app manager. `rofi` resta alternativa opt-in, non default RAM. |
| Mako | `configs/mako/config.in`, startup, tema-apply | `dunst` (X11), solo se notifiche richieste; altrimenti `notify-send` con il backend disponibile | Verificare che `libnotify-bin` trovi un daemon; processi residenti e tema vanno testati. |
| swaybg | avvio da `scripts/labwc-session-start`, generazione temi | `feh --no-fehbg --bg-fill FILE`; fallback colore con `xsetroot` | Impostare sfondo dopo X e prima di IceWM/desktop. Non mantenere `swaybg`. |
| wlogout | `configs/wlogout/{layout,style.css.in}`, `scripts/labwc-power-menu` | Voci native IceWM per logout/restart/shutdown; `labwc-power-menu` diventa helper X11 con scelta `zenity`/`xmessage`/TTY e azioni sicure | Rilevare il comando di init e l'azione permessa da Q4OS; niente assunzione indiscriminata `systemctl`. |
| grim/slurp | `scripts/labwc-screenshot` | `scrot` (`scrot -s` per selezione area); `maim` solo se necessario e disponibile i386 | Salvare in `~/Pictures/Screenshots`, creare directory, notificare solo se backend attivo. |
| swaylock | scorciatoie in `configs/labwc/rc.xml`, `scripts/labwc-power-menu` | `slock` come default leggero; `i3lock` alternativa se i386 e tema/UX lo richiedono | Verificare lock/unlock da TDM/X11. Non lasciare una scorciatoia che lancia swaylock. |
| `xdg-desktop-portal-wlr` | `CORE_PKGS` in `install.sh` e doctor | Rimuovere backend WLR; usare portal GTK solo se serve a Flatpak/app con screen capture | Non installare portali senza consumer. Valutare i386/GTK nel repo Q4OS. |
| Indicatore batteria layer-shell | `scripts/labwc-battery-indicator`, `scripts/labwc-session-start`, preferenze e `install_battery_addons()` | Preferire applet IceWM/APM supportata; fallback manuale X11 a polling lento solo se hardware non è esposto all'applet | Il Presario 700 può esporre APM o ACPI in modo diverso. Leggere sysfs/`acpi`/`upower` sul target. Evitare finestra always-on-top GTK permanente. |
| `labwc/rc.xml`, `menu.xml`, `themerc` e autostart | `configs/labwc/{rc.xml,autostart,environment}`; `scripts/render-menu.py` | `~/.icewm/{preferences,menu,keys,toolbar,winoptions,startup}` e `~/.icewm/theme` | Il generatore XML non è riutilizzabile come output: separare dati app/favoriti dal renderer IceWM. |
| Sessione labwc | `scripts/labwc-session-launch`, `scripts/labwc-session-start`, `configs/labwc/autostart` | X session `.desktop` in `/usr/share/xsessions`, `.xsession`/`.xinitrc`, `icewm-session` | Togliere logica compositor Wayland/Cage. Mantenere log, controlli, una sola startup e fallback affidabile. |
| Cage e wrapper | `scripts/labwc-cage`, `labwc-cage-app`, `labwc-cage-help`, `labwc-return`, `labwc-session-launch` | **Rimuovere** i wrapper e le chiamate | Nessun vantaggio su X11 a 254 MB; Cage è un compositor DRM kiosk, non una modalità X11. |
| HUD batteria Cage/FreeTube-Cage | `scripts/labwc-cage-hud`, `labwc-freetube-cage`, `freetube-close-overlay`, `addons/battery-hud`, `install_battery_addons()` | **Rimuovere** HUD, native messaging e shortcut Cage | Sono dipendenze della funzione eliminata. Conservare estensioni browser non legate al HUD. |
| FreeTube | `install_freetube()`, `configure_freetube()`, menu e file `.desktop` | Escludere dal target i386; mantenere accesso a YouTube con Firefox ESR/Chromium, secondo disponibilità e RAM | Il percorso attuale scarica pacchetto amd64 e può consumare ~100–250 MB disco; non consentire quel download su i386. |
| Noctalia | `install_noctalia()`, prompt shell, package flow, startup/config | Eliminare opzioni, repository e rami di fallback | Non disponibile i386 e non adeguata al budget RAM. |
| Scaler Rust | `tools/labwc-screen-scaler.rs`, compilazione in `install.sh`, desktop entry | Sostituire con wrapper `xrandr` per risoluzioni/rotazione reali; **rimuovere** scaling DPI/UI se non implementabile senza componente pesante | `xrandr` cambia mode, non fa scaling universale DPI. Doctor segnala assenza del comando, non compila Rust. |
| App e menu dinamico | `scripts/render-menu.py`, `labwc-menu-watch`, `labwc-menu-editor`, `labwc-app-manager` | Rendering `menu` IceWM e refresh via menu reload/`icewm --restart` solo quando disponibile; mantenere CLI list/add/remove/favorites | IceWM menu non è XML labwc. Verificare refresh senza terminare app o perdere preferenze. |
| Login SDDM/TDM | `configs/sddm/**`, `labwc-login-theme*`, `install_sddm_theme()` e session registration | TDM e sessione X11 Q4OS come default; mantenere temi SDDM solo come opzione per sistemi che hanno già SDDM | Non sostituire TDM di default né forzare tema QML. Accettazione distinta per TDM, SDDM e TTY. |
| Temi, sfondi, icone GTK | `configs/themes`, `configs/wallpapers`, `scripts/generate-{wallpapers,icons}.py`, `configs/gtk/settings.ini` | Conservare palette, wallpaper e icone; applicare sfondo `feh`, GTK via `settings.ini`/GSettings quando presenti | Non legare più gli stessi temi a CSS Waybar/Fuzzel/Mako. |
| Audio | `scripts/labwc-audio-key`, `install_audio_keys()`, `install.sh` | Riutilizzare controllo `pactl`/`wpctl` solo se backend installato; mappare tasti con `xbindkeys` o `icewm/keys` + `amixer`/helper | Testare ALSA su hardware; PipeWire non va assunto. Togliere le istruzioni “anche in Cage”. |
| Bluetooth | `scripts/labwc-bluetooth`, `scripts/bluetooth-state`, policy in installer | Conservare CLI/UI e stato persistente; dipendenze BlueZ/rfkill opzionali | Semplificare service/udev solo dopo test Q4OS; non legare a sessione Wayland. |
| Touchscreen/gesti | `labwc-touchscreen`, `labwc-touch-tap`, configurazione udev | Conservare rilevamento e click; X11 usa `xinput`/driver libinput. `lisgd` solo se compatibile, configurato per X11 | Feature opzionale e device-specific. `wvkbd` è Wayland: rimuovere/sostituire con tastiera X11 solo se necessaria. |
| ZRAM / RAM / backup / update / doctor | `labwc-zram`, `labwc-doctor`, `labwc-update-*`, funzioni backup in `install.sh` | Conservare UI on-demand, ma sostituire controlli Wayland/servizi non disponibili e mantenere installazione/restore | Non avviare pannelli o polling GTK al login. Misurare pressione RAM e verificare swap di sistema. |

## 2. Profilo risorse e pacchetti i386

### Profilo default Presario 700

IceWM taskbar nativa, un terminale X11 leggero, PCManFM solo quando aperto, `dmenu`, wallpaper statico `feh`; nessun compositor, dock, tray extra o daemon superfluo. Scegliere 3–4 workspace. Avvio silenzioso; browser, notifiche, audio, Bluetooth, clipboard, touchscreen e UI amministrative non devono partire se non richiesti.

Proposta pacchetti da verificare con `apt-cache policy`/`apt-cache show` nei repository Q4OS **i386 reali** prima di inserirli in `CORE_PKGS`:

| Gruppo | Pacchetti candidati | Regola |
|---|---|---|
| Sessione | `icewm`, `xinit`, `x11-xserver-utils`, `x11-utils`, `xserver-xorg` o driver già fornito da Q4OS, `dbus-x11` | Non duplicare Xorg presente nell'installazione Q4OS; `icewm-session` va verificato come binario/pacchetto. |
| Input/menu | `dmenu`, `xdotool`, `wmctrl` | `wmctrl` solo se usato da minimized-window helper o menu; altrimenti escluderlo. |
| Background/notifiche | `feh`, `dunst`, `libnotify-bin` | `dunst` opzionale; niente servizio se non usato. |
| Screenshot/lock | `scrot`, `slock` | Confermare candidate i386 e testare lock; `maim` alternativa, non doppio install. |
| Permessi/desktop | `lxpolkit`, `pcmanfm`, `xdg-utils`, `xdg-user-dirs`, `hicolor-icon-theme` | `pcmanfm` conservato come app on-demand; evitare autostart di GVFS se non serve. |
| Terminale | `xterm` | Sostituisce `foot` che non è X11. Mantenerlo minimale e testare locale/font. |
| Runtime utili | `python3`, `python3-gi`, `python3-gi-cairo`, `python3-pil`, `zenity` (opzionale), `jq` (se usato) | Installer/wizard e app GTK su richiesta. La modalità CLI deve funzionare senza GTK/Zenity. |
| Sistema opzionale | `zram-tools`, `rfkill`, `bluez`, `acpi`/`upower`, `pavucontrol`, `alsa-utils`, `pulseaudio-utils`, `network-manager-gnome` | Solo se feature scelta o assente dal sistema base; rilevare gestore audio e rete prima di aggiungere. |
| Grafica/icone | `librsvg2-common`, `adwaita-icon-theme`, `fonts-noto-core`, font monospace leggero | Solo per funzioni che le usano. Limitare font grandi/emoji su disco e RAM. |

### Da escludere dalla lista core e rimuovere con cautela

Eliminare dal `CORE_PKGS`/`OPTIONAL_PKGS` e dalla logica di installazione: `labwc`, `waybar`, `fuzzel`, `swaybg`, `mako-notifier`, `wl-clipboard`, `wtype`, `grim`, `slurp`, `swaylock`, `wlogout`, `wlrctl`, `cage`, `xwayland` (se nessuna app legacy la richiede), `xdg-desktop-portal-wlr`, `gir1.2-gtklayershell-0.1`, `qtwayland5`, `qt6-wayland`, moduli QML Qt 5/6, `swayidle`, `wlr-randr`, `wdisplays`, `kanshi`, `wvkbd` e `foot-terminfo`. Rimuovere `cliphist` se clipboard history non resta supportata.

Non rimuovere indiscriminatamente pacchetti preesistenti: l'installer non deve fare purge globale. Disinstallare solo i pacchetti del vecchio stack che installazioni precedenti hanno aggiunto e solo con opt-in/preview, escludendo dipendenze usate da altre sessioni Q4OS. `xwayland` non è necessario per IceWM, ma può servire a sessioni Wayland mantenute nel sistema.

Firefox ESR e Chromium: mantenere flussi esistenti, ma in modalità 254 MB non installare browser automaticamente. Firefox ESR è opzione preferita, ma va comunque misurato; Chromium e browser moderni possono esaurire RAM. FreeTube/Noctalia e binari amd64 vanno filtrati prima di qualunque download.

## 3. Rebranding, percorsi e migrazioni

### Identità pubblica

- Nome prodotto, banner, `.desktop`, log e README: `icewm-q4os` / `icewm-q4os-32bit` secondo il contesto.
- Repository e URL da impostare su `https://github.com/reverseloop-dev/icewm-q4os-32bit` in `bootstrap.sh`, `install.sh`, version-info, README, help, desktop entry e generatori.
- Variabili `LABWC_Q4OS_*` → `ICEWM_Q4OS_*`; cercare anche default di cache, path, messaggi d'errore e whitelist origin. Non fare sostituzione cieca nelle chiavi storiche di migrazione.
- Nomi binari `labwc-*` → `icewm-*` per i comandi pubblici mantenuti, e aggiornare chiamanti, desktop file, configurazione e allowlist del doctor nello stesso changeset.
- Lasciare invariati nomi non di prodotto, upstream e licenze. Conservare alias `labwc-*` temporanei solo se servono upgrade compatibili; non installare alias per le feature eliminate.

### Stato utente e migrazione

- Nuova configurazione attiva: `~/.config/icewm/`; stato/app-data/cache: `icewm-q4os` al posto delle radici `labwc-q4os` solo dopo aver predisposto migrazione/backup.
- Non cancellare `~/.config/labwc`, `~/.config/waybar`, `~/.config/fuzzel`, `~/.config/mako` o `~/.config/wlogout`. Prima dell'installazione IceWM, crearne un backup nel formato manifesto già gestito da `backup_*`; poi migrare solo valori semantici ancora validi (tema, terminale, scorciatoie, preferiti, posizione barra eventualmente convertita).
- Non copiare XML `rc.xml/menu.xml` nella nuova directory. Vecchie shortcut vanno mappate esplicitamente in `keys`/`menu` e conservate nei dati di migrazione.
- Le scelte persistenti (`install-options`, tema, update checker, backup) hanno schema/versione; fare migrazione idempotente e non sovrascrivere una scelta IceWM già presente.
- Migrare path globali (`/etc/labwc-q4os`, `/usr/share/labwc-q4os`, `/usr/local/libexec/labwc-q4os`, unità, udev) con backup e rimozione selettiva. Non lasciare helper root vecchi raggiungibili da desktop nuovi.

### Bootstrap / checksum / versione

`bootstrap.sh` contiene repo, cache, variabile `*_FRESH` e hash-ancora del manifest; tutti vanno aggiornati. L'ordine release è: commit sorgenti → `scripts/make-checksums` su working tree pulito/staged secondo il contratto dello script → commit di `SHA256SUMS` e hash aggiornato in `bootstrap.sh` → test bootstrap clone/cache/fresh/manifest errato. Rigenerare `SHA256SUMS` dopo ogni modifica; non inventare l'hash a mano. Aggiornare `VERSION` da `1.28.12` alla prima versione icewm dedicata (es. `0.1.0` o `1.0.0`, decisione release), `CHANGELOG.md` e metadati installati.

## 4. Tema Nitrogen e temi colore

- Sorgente già presente: `configs/icewm/themes/Nitrogen/` con `default.theme`, `COPYING`, XPM, `taskbar/`, `taskbar_top/`, `taskbar_air/`, icone e `ThrowingStones.jpg`.
- Installer copia ricorsivamente il tema, preservando struttura/permessi leggibili, in `/usr/share/icewm/themes/Nitrogen/`. Verificare su pacchetto Q4OS il layout atteso da IceWM e il percorso esatto di `default.theme` prima della release.
- Config utente: `~/.icewm/theme` deve contenere il percorso/valore documentato dal `default.theme` IceWM della distro. Usare link atomico o scrittura temporanea + rename; non creare symlink verso un file inesistente. `preferences` non deve puntare a `~/.config/labwc`.
- Tema predefinito sempre **Nitrogen**. Il wallpaper del tema non deve sovrascrivere il wallpaper della palette progetto se l'utente ne sceglie uno.
- Non ricolorare né riscrivere XPM upstream. Le tre varianti esistenti (`nordic-cobalt`, `muted-crimson`, `sage-emerald`) restano palette UI/GTK, wallpaper e icone generate; collegarle a colori IceWM solo tramite opzioni documentate e testate. Se i parametri di colore non bastano, mantenere Nitrogen fisso e dichiarare le tre varianti come palette applicazioni/sfondi; non duplicare il tema o modificare artwork.
- `scripts/labwc-theme-apply` → `scripts/icewm-theme-apply`: aggiornare salvataggio tema, icone, GTK, wallpaper e login; rimuovere render CSS Waybar/Fuzzel/Mako/wlogout e runtime IPC Noctalia. Applicare tema con comando supportato IceWM (preferire riavvio/reload IceWM documentato; fallback logout/login).
- `scripts/labwc-theme-switcher` → `scripts/icewm-theme-switcher`: mantenere `--list`, selezione a tema e chiamata di apply; aggiornare preferenze e menu.
- Tenere `COPYING` accanto al tema anche nelle directory installate e README: attribuzione/autore, GPL-2, modifiche locali solo se fatte. Non confondere licenza Nitrogen con licenza del progetto.

## 5. Configurazione IceWM e scorciatoie

Installare template versionati in `configs/icewm/`:

- `preferences`: taskbar, orologio, tray, workspaces, menu, focus, font/padding e impostazioni conservative.
- `menu`: output applicazioni generato; menu principale accessibile dal pulsante IceWM e, se possibile, click destro sul desktop tramite config/azioni supportate.
- `keys`: shortcut e binding volume/screenshot/tema/reload/power.
- `toolbar`: solo pulsanti strettamente utili; non duplicare il taskbar.
- `winoptions`: solo regole necessarie, niente decorazioni/animazioni extra per default.
- `startup`: avvia wallpaper `feh`, notifier solo se abilitato, agenti auth richiesti e menu watcher solo se il refresh passivo non basta. Ogni processo va avviato una volta; nessun Cage/Wayland env.
- `theme`: collegamento Nitrogen e preferenze del tema.

Mappatura target: `Super+D` → launcher dmenu (con lista applicazioni sicura); `Super+Return` → terminale X11; volume su/giù/mute → helper ALSA/PulseAudio disponibile; Print → screenshot completo, `Shift+Print` → selezione; `Super+L` → slock; `Super+R` o scorciatoia dedicata → power menu; shortcut tema → theme switcher; reload → comando IceWM/menu supportato; workspace 1–4 → azioni native IceWM. Verificare sintassi IceWM della versione Q4OS, mai copiare binding Labwc alla cieca.

## 6. Menu, icone, preferiti e editor

`scripts/render-menu.py` oggi tratta bene file `.desktop`, categorie, `TryExec`, field codes, duplicati, app Q4OS, menu Settings, preferiti e app utente, ma `build_menu()` produce XML labwc e include azioni/nomi Wayland.

Refactor minimo:

1. Mantenere parsing e discovery dati (`desktop_dirs`, `parse_desktop`, `clean_exec`, `load_apps`, favoriti/placements, protezione voci di sistema) separati dal formato.
2. Sostituire `item()`, `submenu()`, `settings_body()` e `build_menu()` con writer IceWM: `prog` per app, `menu` per sottomenu, `separator`, comandi quotati sicuri e icone con path/nome accettato dall'IceWM installato.
3. Tenere CLI `--render`, `--list`, `--favorites`, add/remove/set-category; salvare preferiti/placements nel nuovo percorso, migrare i vecchi file e usare scrittura atomica.
4. Modificare `labwc-menu-editor` in `icewm-menu-editor`; conservare backend semplice Zenity/Whiptail/TTY e refresh dopo add/remove. Aggiornare `labwc-app-manager` → `icewm-app-manager` senza perdere ricerca, categorie, desktop entries e azioni.
5. Mantenere icone da `.desktop`/tema hicolor; se menu IceWM richiede bitmap o nomi specifici, usare icone installate e non generare conversioni per ogni app. `dmenu` launcher resta privo di icone.
6. Conservare le voci fisse: terminale, PCManFM, preferiti, categorie, Q4OS Software Centre se eseguibile, TOOL reverseloop con preferenze, doctor, zram, update, screenshot e sessione. Rimuovere solo Cage/Noctalia/FreeTube/scaler non supportati.
7. `labwc-menu-watch` → `icewm-menu-watch`: mantenere snapshot e lock solo se davvero necessario; minimizzare polling e usare monitor XDG/eventi o refresh manuale quando possibile.

Test obbligatorio: app con `Exec` contenente `%U`/`%F`, spazi/virgolette, `TryExec` falso, duplicati, categorie senza voci, preferito duplicato/rimosso, app Q4OS, icona mancante, nome localizzato, command injection, file `.desktop` non valido. Generare menu temporaneo e validare avvio IceWM senza sostituire menu utente prima del pass.

## 7. Sessione, login e fallback

- Default: registrare `/usr/share/xsessions/icewm-q4os.desktop` (o nome sessione IceWM coerente) con `Exec=icewm-session`, `TryExec` valido e nome/localizzazione. Verificare come TDM/Q4OS elenca sessioni; non assumere `.desktop` Wayland.
- Usare `~/.xsession`/`~/.xinitrc` solo per utenti che scelgono avvio manuale, con `exec icewm-session`; non far competere due startup file. Fornire helper `icewm-session-launch` per log, env XDG, template assente e `exec`, senza polling compositor o systemd user service.
- TTY: documentare `startx` dopo aver configurato `~/.xinitrc`; forma raccomandata nel README: `exec icewm-session` nel file, poi `startx`. Non promettere `startx icewm-session` finché il target non è stato testato con DBus e Q4OS.
- Logout IceWM deve terminare la sessione X e riportare al login TDM/TTY. Verificare che logout non uccida TDM o avvii un secondo X.
- Nessun SDDM obbligatorio. Se l'utente ha già SDDM, lasciare opzione di selezionare la sessione X11; non cambiare display manager senza consenso esplicito. Temi login SDDM diventano optional e non devono essere dipendenza del desktop.
- Fallback: accesso TTY funzionante, log `~/.local/state/icewm-q4os/session.log`, istruzioni di ripristino e possibilità di selezionare la sessione Q4OS precedente. Installer deve rilevare sessione/display manager e avvisare se non può registrare IceWM.

## 8. Script: riscrivere, adattare, rimuovere

La lista è basata sui file presenti. Prima della modifica eseguire `grep -R` su tutti i chiamanti e le entry generate; completare update di help, desktop entries, doctor e test nello stesso passaggio.

### Riscrivere/convertire

| File attuale | Operazione concreta |
|---|---|
| `install.sh` | In `usage`, `run_install_wizard`, `apply_wizard_output`, `selected_packages`, `show_package_plan`, `install_packages`, `remove_shell_packages`, `install_audio_keys`, `install_freetube`, `install_battery_addons`, `install_sddm_theme`, blocco sessione, setup config e verifica finale: eliminare scelte Waybar/Noctalia, architetture amd64, Cage; introdurre architettura i386, profilo RAM, pacchetti X11, Nitrogen, sessione IceWM, migrazione/backup. Tenere `backup_*`, restore, GRUB opt-in, browser, qpdfview, wizard, zram, audio, Bluetooth, touchscreen, update e Q4OS/Trinity. Non convertire le 3575 righe con un rename globale. |
| `bootstrap.sh`, `scripts/make-checksums` | Cambiare repository/cache/env/log, preservare verifica e trust anchor; rigenerare manifest solo dopo commit previsto. |
| `scripts/render-menu.py` | Riscrivere rendering XML in formato `menu` IceWM; conservare parser, categorie, preferiti, `.desktop`, protezioni e CLI. Aggiornare helper `labwc-*`/`fuzzel` e voci di sessione. |
| `scripts/labwc-session-start` | Convertire in `icewm-session-start`: wallpaper, tema, agenti richiesti, directory XDG, clipboard opzionale, audio, Bluetooth/touch, update-check; niente Wayland vars, layer-shell, Waybar, Noctalia, Cage. |
| `scripts/labwc-session-launch` | Convertire in launcher X11/desktop-session: controlli env, log, config seed e fallback; rimuovere monitor Wayland socket, kill tree Cage e supervisione/restart compositor. |
| `configs/labwc/{autostart,environment,rc.xml}` | Sostituire con `configs/icewm/{startup,preferences,keys,menu,toolbar,winoptions}`; estrarre binding/utili e non preservare XML obsoleto. |
| `scripts/labwc-theme-apply`, `labwc-theme-switcher` | Rimuovere generazione CSS dei componenti eliminati; collegare palette GTK, Nitrogen, wallpaper, icone e temi login opzionali. |
| `scripts/labwc-reload` | Ricaricare menu/config IceWM con comando verificato; non terminare IceWM se un reload basta. Aggiornare menu e sfondo solo se richiesto. |
| `scripts/labwc-screenshot` | Adattare a `scrot`/`maim`, cartella screenshot, notifiche e scorciatoie X11. |
| `scripts/labwc-power-menu` | Mantenere azioni confermate e lock/logout/suspend/reboot/poweroff; sostituire swaylock/wlogout e backend hardcoded con comandi Q4OS rilevati. |
| `scripts/labwc-preferences` | Rimuovere scelta Waybar/Noctalia/position, layer-shell; aggiungere launcher, taskbar/clock/workspaces, wallpaper/Nitrogen, shortcut e profilo RAM. Tutti i pannelli restano on-demand. |
| `scripts/labwc-doctor` | Aggiornare check `valid_xml`/JSONC per config IceWM, controlli Wayland/portal/processi, sessione X11, Nitrogen, menu, pacchetti i386, RAM/swap, driver e servizi. Riparazioni atomiche e backup prima di sovrascrivere. |
| `scripts/labwc-install-wizard` | Rimuovere Noctalia/shell e FreeTube; wizard minimale con RAM profile, browser opt-in, terminale X11, zram, touch, palette e display manager. CLI headless sempre supportata. |
| `scripts/labwc-menu-editor`, `labwc-app-manager`, `labwc-menu-watch` | Rinomina e adattamento al menu IceWM, mantenere add/remove/favorites/categories, refresh e protezione system entries. |
| `scripts/labwc-fuzzel-apps` | Convertire in app picker dmenu o inglobare le funzioni in app manager; mantenere add/remove app `.desktop` e icone, senza imporre Fuzzel. |
| `scripts/labwc-terminal` | Rimuovere selezione `foot`; scegliere `xterm` default, comando fallback e `--run`/fullscreen verificati X11. |
| `scripts/labwc-battery-indicator` | Rimuovere layer-shell UI; mantenere solo lettura batteria/self-test in backend riusabile, se applet nativa non copre l'hardware. Non avviare finestra polling in automatico. |
| `scripts/labwc-audio-key`, `scripts/labwc-bluetooth` | Rimuovere riferimenti Cage/Wayland; mapparli a X11/input e ALSA/Pulse/BlueZ disponibili. |
| `scripts/labwc-zram` | Mantenere UI e `meminfo`/azioni, verificare service manager/`zram-tools`, ridurre grafica/polling e far funzionare la CLI senza GTK. |
| `scripts/labwc-update-*`, `labwc-help`, `labwc-sysinfo`, `labwc-generate-wallpapers`, `scripts/generate-icons.py`, `scripts/generate-login-logo.py` | Rebrand URL/nome, dipendenze e percorsi; conservare funzioni agnostiche. Update deve scaricare repo nuovo e verificare manifest. Sysinfo mostra i386, RAM e sessione. |
| `scripts/labwc-touchscreen`, `labwc-touch-tap` | Conservare detection e mapping; sostituire API/backend Wayland con input X11 dove necessario. Evitare accesso raw input non necessario. |
| `scripts/labwc-login-theme`, `labwc-login-theme-apply` | Rimuovere dall'installazione di default; mantenere solo per SDDM preesistente con consenso e prova QML su i386. TDM non deve essere toccato. |

### Eliminare dal prodotto/installer

`scripts/labwc-cage`, `labwc-cage-app`, `labwc-cage-help`, `labwc-cage-hud`, `labwc-freetube-cage`, `labwc-return`, `scripts/cage-with-help`, `scripts/freetube-close-overlay`, `scripts/battery-native-host`, `addons/battery-hud/` e `tools/labwc-screen-scaler.rs` (dopo migrazione/decisione). Eliminare file `*-cage.desktop`, install path e helper root legati a questi componenti. FreeTube install/config (`install_freetube`, `configure_freetube`) va rimosso o reso disabilitato con errore esplicito su i386, senza network fetch.

Rimuovere i template/config solo quando nessun helper li legge più: `configs/waybar`, `fuzzel`, `mako`, `wlogout`, `labwc`, `configs/sddm/labwc-q4os` e file Wayland-only. I temi SDDM non relativi a labwc possono restare solo se feature login SDDM è mantenuta. `configs/themes`, `wallpapers`, browser extensions YouTube/uBlock/Privacy Badger/enhanced-h264ify, logo e `COPYING` Nitrogen restano.

### Conservare sostanzialmente

`scripts/lib.sh`, backup/restore in `install.sh`, `scripts/generate-icons.py`, `generate-wallpapers.py`, i18n, update GUI/checker, doctor, app manager, sysinfo, zram, Q4OS Software Centre, Trinity/Plasma/LookSwitcher/XPq4 opzionali, Firefox/Chromium standard, qpdfview, Bluetooth, audio, touchscreen, networking e utility non legate a Wayland. Ogni funzione resta solo dopo test su Debian/Q4OS i386.

## 9. Fasi, file, test e criteri di accettazione

| Fase | File principali | Test / uscita |
|---|---|---|
| 0. Baseline | Repo intero, `VERSION`, package list, installer | Registrare `git status`, inventario chiamanti (`grep -R`), test `bash -n`, Python `compileall`, test attuale `scripts/validate.sh`; nessun file sorgente modificato da questa fase piano. |
| 1. Contratto di prodotto | `install.sh`, `README.md`, `README.en.md`, `VERSION`, `CHANGELOG.md` | Nome/versione/URL coerenti; `--help`, `--plan`/dry-run senza root o modifiche; `--minimal`, `--no-gui`, `--skip-apt`, migrazione vecchie opzioni. |
| 2. Sessione IceWM base | `configs/icewm/*`, helper sessione, `.desktop` xsessions, installer | VM Q4OS basic i386: login TDM→IceWM, logout→TDM, fallback TTY `startx`, nessun Waybar/Cage/Wayland daemon, taskbar/workspaces/clock/menu. |
| 3. Tema Nitrogen | tema, theme-apply/switcher, generate wallpaper/icons | Nitrogen effettivamente caricato; XPM integri; `COPYING` installato; wallpaper cambiabile; tre palette non corrompono artwork né tema. |
| 4. Menu e scorciatoie | `render-menu.py`, menu editor/app manager, `keys`, `.desktop` | Tutte le categorie/preferiti e app Q4OS; icone; add/remove; XDG update senza duplicati; scorciatoie dmenu, terminale, lock, screenshot e power. |
| 5. Funzioni di sistema | doctor, sysinfo, zram, audio, Bluetooth, touchscreen, update, backup/restore | Test `--fix` su config corrotta con backup; zram on/off e swap; audio ALSA reale; Bluetooth hardware assente/presente; touchscreen assente/presente; restore da backup. |
| 6. Rebranding/cleanup | tutti gli script, config, addons, `bootstrap.sh`, `SHA256SUMS`, docs | `grep -R` residui: ogni `labwc`/Wayland/Cage deve essere upstream/licenza, migrazione intenzionale o rimosso; nessun URL vecchio in installer; checksum bootstrap valido. |
| 7. Hardware reale | Compaq Presario 700, 254 MB | Avvio cold/warm, login, 4 workspace, Nitrogen, menu/app, lock, screenshot, logout, browser 1 scheda, qpdfview, zram, audio, rete, batteria/APM, suspend/reboot. Misurare RAM idle/post-login, swap, tempi e freeze. |

### Comandi statici e test automatizzabili

- `bash -n install.sh bootstrap.sh scripts/icewm-*` e `shellcheck` sugli script shell modificati.
- `python3 -m compileall -q scripts`; test specifici per renderer menu/desktop entry, generatore icone e parser RAM.
- `scripts/validate.sh` aggiornato: no riferimenti runtime a Waybar/Fuzzel/Mako/wlogout/grim/slurp/swaylock/Cage/Noctalia/FreeTube su i386; no package amd64 URL; temi/icone/template presenti; chmod/session desktop valido.
- Test `install.sh --plan` in VM/container i386 con `apt-cache` target; rendere chiaro che simulation non equivale a install riuscita. Aggiungere `--plan` non privilegiato se attualmente i check iniziali richiedono root.
- Verificare `sha256sum -c --strict SHA256SUMS` e bootstrap: clone pulito, cache valida, cache origin sbagliato, `ICEWM_Q4OS_FRESH=1`, hash manifest non corrispondente.
- In VM Q4OS i386: install minimale senza SDDM, sessione TDM, test menu dinamico, cambio Nitrogen, input/lock/logout e restore. Simulare RAM detection con `/proc/meminfo` fixture per profilo minimal/standard.

### Criteri di accettazione sul Presario

1. Q4OS basic resta avviabile e la sessione IceWM è selezionabile; la sessione preesistente non viene sostituita.
2. IceWM/Nitrogen/taskbar/menu si avviano senza componenti Wayland e senza processi di pannello ridondanti.
3. Profilo 254 MB seleziona minimal, non installa FreeTube/Noctalia/Cage, non scarica amd64 e non avvia browser o UI residenti automaticamente.
4. Menu include app di sistema, preferiti, app manager, utility originali supportate e controlli sessione; menu e icone reggono spazi/localizzazione.
5. Screenshot, lock, volume/audio, zram, Bluetooth, batteria e logout superano test sul dispositivo o vengono dichiarati non supportati senza bloccare login.
6. Doctor distingue problema critico (sessione X/Nitrogen/menu) da optional assente (batteria, Bluetooth, touch); `--fix` fa backup.
7. Install/reinstall/update/restore sono idempotenti; nessun file configurazione o database utente viene cancellato senza backup/consenso.
8. README dichiara limiti browser/254 MB e istruzioni recovery; checksum/bootstrap e URL nuovi verificati.

## 10. README e rischi

### Struttura README consigliata

1. Banner in testa: `TEST · TEST · TEST`, badge giallo/nero e testo esplicito “test release, non usare su macchina senza backup”. Ripetere strisce gialle/nere come separatori visivi, senza sacrificare contrasto/accessibilità.
2. Nome `icewm-q4os-32bit`, target Q4OS basic i386, Compaq Presario 700, 254 MB RAM; avviso hardware sperimentale.
3. Plop Boot Manager e link testuale: <https://www.plop.at/en/bootmanager/download.html>; spiegare che è un aiuto boot per hardware legacy, non requisito dell'installer e non incluso nel progetto.
4. Funzioni mantenute/rimosse: IceWM/Nitrogen, menu/app manager, backup, doctor, zram, driver, rete; esclusioni Noctalia, FreeTube, Cage/HUD.
5. Requisiti, spazio, rete, i386 e cautela su browser moderni/RAM; Q4OS basic/driver grafici legacy.
6. Installazione one-liner e manuale solo dopo URL/hash finali; `--help`, `--plan`, `--minimal`, opzioni; note su privilegi e backup.
7. Login TDM, sessione IceWM, avvio TTY/startx, logout e recovery.
8. Tema Nitrogen e GPL-2, palette/wallpaper, menu, screenshot, audio, zram e troubleshooting.
9. Test su VM vs hardware reale, misure RAM e limiti noti, checksum/release/issue.

### Rischi da gestire

- **254 MB è un vincolo severo**: IceWM ha overhead più basso, ma Xorg, Q4OS base e browser possono comunque esaurire memoria. Non promettere navigazione moderna fluida; misurare idle e attività reale.
- **Q4OS i386 e repository**: `apt-cache show` può restituire pacchetto di architettura sbagliata o versione non compatibile; controllare `dpkg --print-architecture`, `apt-cache policy`, candidate e dipendenze effettive.
- **Hardware legacy**: driver Xorg/APM, risoluzioni, tearing, sospensione e batteria possono essere specifici del chipset; fallback TTY deve restare disponibile.
- **TDM/SDDM**: non scambiare sessioni Wayland e X11; una configurazione SDDM o tema QML può non funzionare su Q4OS/TDM. Nessun cambio DM automatico.
- **Audio**: vecchio mixer potrebbe essere ALSA puro; PipeWire/PulseAudio/keyd non sono garantiti. Mappare tasti senza installare uno stack aggiuntivo non richiesto.
- **Rimozione Cage/FreeTube**: cancellare soltanto scorciatoie/HUD/codice legati a Cage; mantenere browser normali, video nel browser e altri strumenti utili.
- **Rebranding e aggiornamento**: cambiare repo/hash senza migrazione può rompere cache, update checker e restore. Versionare schema e testare percorso da installazione labwc esistente.
- **Licenza Nitrogen**: mantenere `COPYING`, autore e notice; palette generate non devono rimuovere attribuzione né alterare file upstream senza necessità.
- **README TEST e warning**: strisce giallo/nero possono essere poco leggibili; garantire testo, contrasto, banner non ambiguo e indicazioni backup.

## Riepilogo operativo

Prima vertical slice: installer X11 minimale + sessione TDM/X11 + Nitrogen + menu IceWM. Poi migrare feature una alla volta con test e mantenere CLI/fallback. Nessun rename globale o rimozione pacchetti in massa. Target finale: desktop i386 usabile e leggero, non una replica pixel-perfect della shell Wayland.
