<div align="center">
<h3><em>L’accesso al digitale è un diritto, non un lusso:<br>
saper adattare e far rinascere un vecchio PC<br>
significa trasformare ciò che sembra superato<br>
in un’opportunità concreta per tutti,<br>
senza escludere nessuno.</em></h3>
</div>

# labwc-q4os *rebirth* 64bit

🇮🇹 **Italiano** · 🇬🇧 [Read this README in English](README.en.md)

**Un desktop Debian leggero, pronto all’uso, per Q4OS 6 e Debian 13.** labwc-q4os aggiunge una sessione Wayland senza sostituire Trinity o Plasma.

- Configurazione pensata per PC datati, anche con **1 GB di RAM**; Q4OS 6 è la base collaudata, Debian pura è in fase di test.
- Include temi, barra e launcher, login, strumenti di configurazione, aggiornamenti e diagnostica.
- Scegli **Waybar + Fuzzel** per consumi ridotti (consigliato con 1–2 GB di RAM) oppure **Noctalia v5** da provare con più memoria.
- La modalità **Cage** avvia una sola app a schermo intero e riduce i componenti attivi.

**Q4OS resta integro:** labwc-q4os aggiunge una sessione selezionabile al login. Non richiede di cambiare hardware.

> **[Scarica Q4OS 6](https://www.q4os.org/downloads1.html)**

[![Q4OS](https://img.shields.io/badge/Q4OS-6.x%20Andromeda-1e293b?style=flat-square)](https://q4os.org)
[![Debian](https://img.shields.io/badge/Debian-13%20Trixie-a80030?style=flat-square)](https://debian.org)
[![Wayland](https://img.shields.io/badge/Wayland-labwc-3b82f6?style=flat-square)](https://labwc.github.io)
[![License](https://img.shields.io/badge/license-MIT-4d9375?style=flat-square)](LICENSE)

> **reverseloop-dev** · https://github.com/reverseloop-dev/labwc-q4os · **v1.28.8**

---

<table>
<tr>
<td width="50%"><img src="preview/btop-labwc.png" alt="btop++ a tutto schermo su labwc con Noctalia"><br><em><b>btop++</b> a tutto schermo in <b>labwc</b> con <b>Noctalia</b>, solo CPU e memoria: <b>≈801 MiB</b> usati, CPU 2%. La shell consuma più di Waybar.</em></td>
<td width="50%"><img src="preview/btop-cage.png" alt="btop++ a tutto schermo su cage-kiosk"><br><em><b>btop++</b> a tutto schermo in <b>cage-kiosk</b>, solo CPU e memoria: <b>≈649 MiB</b> usati, CPU 0%. Nessuna shell né barra.</em></td>
</tr>
<tr>
<td width="50%"><img src="preview/firefox-labwc.png" alt="Firefox su labwc con about:processes"><br><em><b>Firefox</b> in <b>labwc + Noctalia</b>: i consumi letti da <code>about:processes</code>.</em></td>
<td width="50%"><img src="preview/firefox-cage.png" alt="Firefox su cage-kiosk con about:processes"><br><em><b>Firefox</b> in <b>cage-kiosk</b>: gli stessi consumi da <code>about:processes</code>.</em></td>
</tr>
</table>
<p><em>Per tenere sott'occhio la carica anche quando la barra non si guarda, il progetto include una piccola app <b>indicatore batteria</b> sempre in basso: contorno neon, riempimento e percentuale. Segue la colorazione del tema; la posizione è selezionabile tra <b>sinistra, centro e destra</b>.</em></p>



<table>
<tr>
<td align="center"><img src="preview/battery-red-left.png" alt="Indicatore batteria rosso a sinistra"><br><em>Rosso, sinistra</em></td>
<td align="center"><img src="preview/battery-blue-center.png" alt="Indicatore batteria blu al centro"><br><em>Blu, centro</em></td>
<td align="center"><img src="preview/battery-green-right.png" alt="Indicatore batteria verde a destra"><br><em>Verde, destra</em></td>
</tr>
</table>


## Trinity o Labwc: scegli tu

**Q4OS resta il sistema di base.** labwc-q4os non sostituisce Trinity o
Plasma: aggiunge una sessione **labwc** selezionabile al login. Puoi tenere
tutto e scegliere ogni volta l'ambiente che preferisci.

- 🚦🟠 <span style="color:#f97316">**Trinity** è la sessione classica di Q4OS:
  barra, menu Start e disposizione simile a Windows. È la scelta giusta se
  arrivi da Windows, se ti trovi meglio con un'interfaccia tradizionale o se
  vuoi restare fedele al desktop Q4OS. L'installer può aggiungere
  **LookSwitcher** (solo per Trinity) per cambiarne i temi in un clic e
  scaricare **XPq4** per il look Windows.</span>
- 🚦🟢 <span style="color:#22c55e">**Labwc** è la sessione Wayland di questo
  progetto: compositor minimale, **massima reattività**, poche distrazioni e
  consumo ridotto di CPU, RAM e GPU. È pensata per chi vuole un desktop moderno
  ed essenziale, soprattutto su PC vecchi o poco potenti.</span>
- 🚦🔴 <span style="color:#ef4444">**Plasma** resta disponibile per chi
  preferisce l'ambiente KDE completo. Richiede però molta più RAM e spazio su
  disco: è **sconsigliato** su PC datati o con poca memoria (RAM) o poco spazio
  di archiviazione.</span>

In breve: **Trinity per la familiarità di Windows, Labwc per la reattività e
un ambiente sobrio.**

## Cosa aggiunge labwc-q4os

- Compositor **labwc** con decorazioni arrotondate, ombre e snap; finestre con
  i tre pulsanti classici.
- **Waybar + Fuzzel** (default) oppure **Noctalia v5**: barra, launcher,
  notifiche, orologio, tray e menu sessione, con la leggerezza di componenti
  separati o l'integrazione di una shell unica.
- **Mako** per le notifiche, **swaybg** per lo sfondo, **swaylock** per il
  blocco e **labwc-power-menu** per la sessione.
- **Terminale selezionabile**: **foot** leggero (default) oppure **Terminator**
  evoluto; `Super + Invio`, menu e app `Terminal=true` rispettano la scelta.
- Tre temi completi e intercambiabili a caldo, con tre sfondi 2560×1440 e icone
  SVG originali coordinate alla palette.
- **Grafica coerente**: tutte le app del progetto (Preferenze, ZRAM, Login,
  Aggiornamenti, App in Fuzzel, App nel menu) seguono il tema attivo.
- Le finestre delle app reverseloop supportano lo scroll verticale quando il
  contenuto supera l'altezza dello schermo.
- **Tre schermate di login SDDM** con layout diversi (Aurora Card, Split
  Studio, Bottom Dock), tastiera IT e sessione Labwc preselezionata. Il login
  può seguire automaticamente i colori dello sfondo.
- **App nel menu Labwc** e **App in Fuzzel**: aggiungi, organizza o rimuovi le
  applicazioni con selezione icona; le voci di sistema restano protette.
- **Chromium** oppure **Firefox ESR**, con le tre estensioni
  (**uBlock**, **Privacy Badger**, **enhanced-h264ify**); **qpdfview** come
  lettore PDF leggero; **FreeTube** per YouTube con GUI; **btop** per
  monitorare il sistema.
- **Wizard di installazione** GTK: pagine colorate con il tema, angoli
  arrotondati, scelte sì/no e **Indietro/Avanti** fino alla prima pagina.
- **Preferito YouTube 360p** in Chromium e Firefox ESR; aggiornamenti delle app
  esterne (Firefox ESR, Noctalia) tramite i loro repository APT.
- **RIDOTTO AD ICONA** sotto **File manager**: menu dinamico (pipemenu) con
  le finestre ridotte a icona; un clic le ripristina, anche con Noctalia.
- **ZRAM**, **Labwc Doctor**, **Preferenze**, desktop 1–4 e guida integrata in
  italiano.
- **Indicatore batteria** in basso (sinistra, centro o destra) con percentuale
  esatta, riempimento proporzionale e contorno neon; posizione e percentuale si
  scelgono dalle **Preferenze**.
- **Menu corto**: Impostazioni e TOOL reverseloop raggruppati in sottomenu
  tematici, così le voci non vengono tagliate. Le app create dall'utente
  (file `.desktop` in `~/.local/share/applications`) finiscono tutte dentro
  **TOOL reverseloop**, nelle stesse categorie del menu principale, e le
  chiamate duplicate (stesso programma, preferite, voci fisse) vengono
  eliminate: ogni app compare una sola volta.
- **Q4OS Software Centre** nel menu **Sistema** anche in labwc, e menu
  **auto-aggiornato** (`labwc-menu-watch`): VLC va subito in Multimedia, le voci
  senza categoria in **Altre applicazioni**.
- **Bluetooth** spento di default; se lo accendi da *TOOL reverseloop >
  Sistema e diagnostica > Bluetooth* (o con `bluetoothctl`) resta acceso anche
  dopo il riavvio, e se lo spegni resta spento.
- **GRUB** (solo se rispondi sì alla domanda, default no): attesa del menu di
  avvio ridotta a **1 secondo**, con backup di `/etc/default/grub`. La domanda
  è presente sia nell’installazione da terminale sia nel **wizard GTK**, e
  anche nel prompt di **aggiornamento rapido** con GUI.
- **Aggiornamenti interattivi**: controllo versione, popup di avviso con
  chiusura dopo 15 s e aggiornamento nel terminale che rifà le domande; nel
  prompt grafico puoi riconfermare l’attesa GRUB di 1 secondo.
- zram e swappiness configurabili durante l'installazione.

**In sintesi:** il wizard GTK raccoglie le scelte principali (browser, shell,
terminale, zram, swappiness, **GRUB a 1 secondo**, touchscreen, LookSwitcher,
qpdfview), poi la shell completa layout, display manager e tema. Ogni domanda
ha un flag (`--keyboard`, `--zram`, `--touch`, `--lookswitcher`, `--shell`,
`--terminal`, `--sddm`, `--theme`, `--browser`, `--qpdfview`, `--grub-1s`);
`--quick` e `--configure` forzano aggiornamento rapido o configurazione.

---

## Anteprime

| Nordic Cobalt (blu) | Muted Crimson (rosso tenue) | Sage Emerald (verde salvia) |
|---|---|---|
| ![Nordic Cobalt](preview/nordic-cobalt.png) | ![Muted Crimson](preview/muted-crimson.png) | ![Sage Emerald](preview/sage-emerald.png) |

Ogni sfondo riporta la firma discreta `reverseloop-dev` in basso a destra.

### Le app del progetto

| Preferenze della scrivania | App nel menu Labwc |
|---|---|
| ![Preferenze](preview/app-preferences.png) | ![App nel menu](preview/app-manager.png) |

| Aggiornamenti e storico versioni | ZRAM — memoria compressa |
|---|---|
| ![Aggiornamenti](preview/app-update.png) | ![ZRAM](preview/app-zram.png) |

### Barra: Waybar e Noctalia

| Waybar (tema blu) | Noctalia v5 (tema blu) |
|---|---|
| ![Desktop con Waybar](preview/desktop-waybar-blue.png) | ![Desktop con Noctalia](preview/desktop-noctalia-blue.png) |

### Batteria in Cage: browser e FreeTube

In Cage il HUD batteria resta visibile dentro l’app scelta, anche a schermo
intero: percentuale, stato di carica e durata stimata.

| Firefox ESR in Cage | FreeTube in Cage |
|---|---|
| ![Batteria in Firefox Cage](preview/firefox-cage-battery.png) | ![Batteria in FreeTube Cage](preview/freetube-cage-battery.png) |

Tutte le finestre usano le decorazioni di labwc con i tre pulsanti
**riduci a icona, ingrandisci, chiudi** in alto a destra. Anche Chromium viene
avviato con le opzioni Wayland e le decorazioni richieste.

---

## Novità recenti

- Temi, barra e login mantengono le scelte selezionate anche dopo aggiornamenti e cambi di shell.
- Migliorati avvio della barra, cambio shell, scala schermo, indicatore batteria e risparmio energetico.
- Aggiornamenti verificati tramite API GitHub; screenshot e didascalie dei consumi sono stati aggiornati.
- Terminale selezionabile, tre switch di sessione, polling ridotto e backup multipli con restore scelto.

Dettagli release per release: **[CHANGELOG.md](CHANGELOG.md)**.

---

## Requisiti

- **Q4OS 6.x** (base Debian 13) oppure **Debian 13 o successiva**.
  Q4OS 5.x / Debian 12 **non** includono labwc nei repository: in quel caso
  l'installer si ferma con un messaggio chiaro prima di modificare il sistema.
- GPU e driver in grado di eseguire una sessione Wayland (Intel, AMD, NVIDIA
  con driver proprietari aggiornati).
- Utente normale con privilegi `sudo`. **Non eseguire lo script come root.**
- Connessione internet per i pacchetti `apt` (circa 300–500 MB).
- `git` per l'installazione one-liner.

La sessione Q4OS preesistente resta intatta: labwc viene aggiunto come voce
in `/usr/share/wayland-sessions`. Se è attivo **TDM** — che non supporta
Wayland — l'installer propone di installare e attivare **SDDM** (default sì),
mantenendo Trinity/Plasma selezionabili al login. Con `--keep-tdm` il display
manager non viene toccato; in tal caso si può avviare Labwc da TTY con
`dbus-run-session labwc`.

## Installazione

### One-liner

```bash
curl -fsSL --proto '=https' --proto-redir '=https' --tlsv1.2 https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh | bash
```

Con opzioni:

```bash
curl -fsSL --proto '=https' --proto-redir '=https' --tlsv1.2 https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh \
  | bash -s -- --theme blue --yes
```

### Manuale

```bash
git clone https://github.com/reverseloop-dev/labwc-q4os.git
cd labwc-q4os
./install.sh
```

### Terminale

Il wizard propone **foot**, leggero e predefinito, oppure **Terminator**,
terminale evoluto con più funzioni ma più esigente in RAM e CPU.

<img src="preview/install-terminal-choice.png" alt="Scelta del terminale nel wizard" width="640">

| foot — default | Terminator — evoluto |
|---|---|
| ![Terminale foot](preview/terminal-foot.png) | ![Terminale Terminator](preview/terminal-terminator.png) |

La scelta vale per `Super + Invio`, per il menu e per le app `Terminal=true`;
si cambia con `--terminal foot|terminator` o rieseguendo l'installer.

### Piano pacchetti

`--plan` (alias `--dry-run`) mostra i pacchetti richiesti e il delta APT senza
installare nulla. `--minimal` esclude gli opzionali consigliati.

<img src="preview/install-plan.png" alt="Piano pacchetti e delta APT" width="640">

### Opzioni

<details>
<summary>Opzioni dell'installer</summary>

| Opzione | Effetto |
|---|---|
| `--theme blue\|red\|green` | Tema iniziale: `nordic-cobalt`, `muted-crimson`, `sage-emerald` |
| `--theme nordic-cobalt` | Nome completo del tema |
| `--yes` | Nessuna domanda: zram e swappiness attivi, tema corrente o blu |
| `--zram` / `--no-zram` | Attiva/disattiva zram senza prompt |
| `--keyboard LAYOUT` | Layout labwc/login: `it`, `us`, `it,us` (default rilevato) |
| `--touch` / `--no-touch` | Installa o esclude tastiera su schermo e gesti touch |
| `--shell waybar\|noctalia` | Barra/launcher: Waybar+Fuzzel (default) o Noctalia v5 |
| `--terminal foot\|terminator` | Terminale: foot leggero (default) o Terminator evoluto |
| `--minimal` | Solo pacchetti base, senza opzionali consigliati |
| `--plan` / `--dry-run` | Mostra piano pacchetti e delta APT, senza installare |
| `--lookswitcher` / `--no-lookswitcher` | Selettore temi LookSwitcher per Trinity (solo Trinity) |
| `--xpq4` / `--no-xpq4` | Scarica XPq4 sul Desktop (cartella INSTALLER XPQ4, per Trinity) |
| `--browser chromium\|firefox\|both\|none` | Sceglie uno o entrambi i browser e le estensioni |
| `--chromium` / `--firefox` | Scorciatoie per `--browser chromium` / `firefox` |
| `--no-chromium` / `--no-browser` | Nessun browser (compatibilità) |
| `--qpdfview` / `--no-qpdfview` | Installa o esclude qpdfview, lettore PDF leggero |
| `--freetube` / `--no-freetube` | Installa o esclude FreeTube 0.23.15 (senza SABR) |
| `--both-browsers` | Installa sia Chromium sia Firefox ESR |
| `--quick` | Aggiorna subito con le opzioni salvate, senza domande |
| `--configure` | Chiede comunque tutti i parametri prima di aggiornare |
| `--swappiness N` | Imposta `vm.swappiness` a `N` (0–200) |
| `--no-swappiness` | Non modificare `vm.swappiness` |
| `--restore [ID]` | Ripristina l'ultimo backup o quello indicato, senza installare |
| `--list-backups` | Elenca i backup disponibili (ultimi tre) |
| `--no-restore` | Salta la domanda sul ripristino |
| `--sddm` | Installa e attiva SDDM se TDM non supporta Wayland |
| `--keep-tdm` | Non toccare il display manager |
| `--skip-apt` | Salta l'installazione pacchetti (solo configurazione) |
| `--force-os` | Procede anche su distribuzioni non Debian |
| `--help` | Aiuto |

**Tutte le domande sono all'inizio**, prima di `sudo` e di qualsiasi modifica.
Nelle installazioni normali, se c'è un display, le scelte di installazione
(browser, shell, zram, swappiness, touchscreen, LookSwitcher, XPq4, qpdfview) si fanno in un **wizard GTK**: pagine colorate, checkbox e pulsanti Indietro/Avanti; la shell completa con le
domande rimanenti. Con `--yes`, `--quick` o qualsiasi flag esplicito la GUI
non viene aperta. Per saltarla anche in modalità grafica:
`LABWC_Q4OS_NO_GUI=1`. Dopo il riepilogo parte l'installazione con le scelte
fatte; con `--yes` non viene chiesto nulla e si usano i default.

La **prima domanda** è il **ripristino**: *“Ripristinare la configurazione
dall'ultimo backup?”* (default **No**). Rispondendo sì lo script rimette i file
com'erano prima dell'ultimo aggiornamento e termina; `--restore` lo fa senza
domanda, `--no-restore` la salta. Subito dopo, se c'è un'installazione
precedente, arriva la domanda *“Vuoi modificare i parametri prima di
aggiornare?”*:
- **Sì** → vengono chieste le opzioni qui sotto;
- **No** → aggiornamento rapido con le opzioni salvate in
  `/etc/labwc-q4os/install-options`: nessuna domanda, solo la password `sudo`.

1. **layout tastiera** — rilevato dal sistema (`it`, `us`, `it,us`), saltato
   con `--keyboard` o `--yes`.
2. **zram** — RAM compressa con `zstd`, 50% della RAM. Migliora la reattività
   soprattutto su macchine con 2–8 GB.
3. **swappiness** — parametri `vm.swappiness` e `vm.vfs_cache_pressure`
   persistenti in `/etc/sysctl.d/99-labwc-performance.conf`.
4. **touchscreen** — se il PC ha un pannello touch, installa tastiera su
   schermo e gesti (default sì se viene rilevato).
5. **LookSwitcher / XPq4** — solo se Trinity è installato: selettore di temi e
   installer XPq4 per il look Windows; non toccano labwc.
6. **shell desktop** — Waybar + Fuzzel (default, leggero) oppure Noctalia v5
   (shell integrata, più risorse; repository APT di terze parti).
7. **display manager** — solo se è attivo TDM: propone SDDM per rendere
   Labwc selezionabile al login (TDM resta installato).
8. **tema iniziale** — blu Nordic Cobalt, rosso Muted Crimson o verde Sage
   Emerald.
9. **browser** — Chromium, Firefox ESR, entrambi o nessuno, con una riga che spiega a cosa
   serve ciascuno. Il browser scelto non viene reinstallato; se l'altro è già
   installato, chiede se disinstallarlo (default no). Le tre estensioni vengono
   configurate automaticamente.
10. **qpdfview** — solo se non è già installato: chiede se aggiungere il lettore
    PDF leggero. Non cambia le associazioni dei file e non reinstalla nulla.

Scelta tecnica trasparente: con zram lo swap avviene in RAM compressa, quindi
`vm.swappiness=100` è desiderabile e non consuma il disco. Senza zram il
valore scende a `10` per evitare swap su disco prematuri. In entrambi i casi
`vm.vfs_cache_pressure=50` mantiene in cache inode e dentry, riducendo il
lavoro del disco. Con zram viene anche impostato `vm.page-cluster=0`, ottimale
per la compressione in RAM.

zram viene configurato anche se scegli di non attivarlo: potrai accenderlo e
spegnerlo in qualsiasi momento dal pannello grafico **ZRAM — memoria
compressa** nel menu del tasto destro, con indicatori di uso, compressione,
swap e RAM in tempo reale.

Al termine, se SDDM è stato attivato riavvia il sistema e scegli **Labwc**
dal login. Con TDM: **Menu → Session Type → Labwc** (se disponibile).

</details>

I comandi `labwc-*` sono installati in `~/.local/bin`, che Debian/Q4OS
aggiunge al `PATH` al login. Se il tuo profilo non lo fa:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

## Dopo l'installazione

Al primo login partono automaticamente:

- con **Waybar + Fuzzel** (default): sfondo del tema (`swaybg`), Waybar,
  Mako per le notifiche;
- con **Noctalia v5**: la shell Noctalia, che gestisce barra, launcher,
  notifiche, centro di controllo e sfondo (Waybar/Mako/swaybg non partono);
- in entrambi i casi: `nm-applet`, `lxpolkit` e, se attiva, la cronologia
  appunti con `cliphist`.

### Avvio più leggero

- **Preferenze → Avvio sessione**: tre switch per cronologia appunti,
  indicatore batteria e controllo aggiornamenti.
- Indicatore batteria avviato solo se la batteria esiste e non è nascosto.
- `labwc-menu-watch` controlla ogni **15 s**; desktop, CPU e RAM si aggiornano
  ogni **5/5/10 s**.
- Il wrapper di sessione usa il marker `session-ready` invece di un'attesa
  fissa: la shell compare prima e il watchdog non duplica l'avvio.

### Tasti rapidi

`Super` è il tasto Windows/Logo.

| Combinazione | Azione |
|---|---|
| `Super + Invio` | Terminale scelto: foot o Terminator |
| `Super + D` | Launcher: Noctalia (se scelto) o Fuzzel |
| `Super + Spazio` / `Alt + F2` | Launcher Fuzzel |
| `Super + E` | File manager (pcmanfm) |
| `Super + Q` / `Alt + F4` | Chiudi finestra |
| `Super + A` | Massimizza / ripristina |
| `Super + F` | Schermo intero |
| `Super + Frecce` | Snap a sinistra/destra/alto/basso |
| `Super + Tab` / `Alt + Tab` | Finestra successiva |
| `Super + 1…4` | Vai al desktop |
| `Super + Shift + 1…4` | Sposta finestra sul desktop |
| `Super + Shift + R` | Ricarica menu, tema e Waybar |
| `Super + Shift + T` | Cambia tema |
| `Super + Shift + M` | Editor app del menu |
| `Super + Shift + H` | Guida completa |
| `Stampa` / `Super + Shift + S` | Screenshot area (grim + slurp) |
| `Super + Stampa` | Screenshot schermo intero |
| `Super + L` | Blocca schermo |
| `Super + Ctrl + L` | Menu sessione |
| Tasti volume/luminosità | Audio e brightnessctl |

Tasto destro sul desktop: menu completo. **Doppio clic sinistro sul desktop:**
guida, scorciatoie e informazioni di sistema (versioni, tema, repo, ultimo
aggiornamento). Tasto destro sul titolo: menu della finestra. Rotellina sul
desktop: cambia desktop.

---

## Temi

| Tema | Palette | Carattere |
|---|---|---|
| **Nordic Cobalt** | `#1e293b` · `#3b82f6` | Blu profondo, riposante, tech |
| **Muted Crimson** | `#261c1e` · `#c0565b` | Rosso spento, caldo, sofisticato |
| **Sage Emerald** | `#1b2624` · `#4d9375` | Verde salvia, equilibrato, naturale |

Il cambio tema aggiorna in tempo reale:

- `themerc-override` di labwc (bordi, titoli, menu, OSD, snap overlay);
- `~/.config/waybar/style.css`;
- `~/.config/fuzzel/fuzzel.ini`;
- `~/.config/mako/config`;
- `~/.config/wlogout/style.css`;
- lo sfondo del desktop.

Il tema scelto resta in `~/.config/labwc/theme` e **non viene riportato a
Nordic Cobalt** dagli aggiornamenti rapidi o dal cambio shell: quel file ha
priorità sulle opzioni salvate dall’installer. Con Noctalia la palette segue
lo sfondo del tema.

Comandi:

<details>
<summary>Comandi per cambiare tema</summary>

```bash
labwc-theme-switcher                 # selettore Fuzzel/Zenity
labwc-theme-switcher nordic-cobalt   # cambio diretto
labwc-theme-switcher muted-crimson
labwc-theme-switcher sage-emerald
```

</details>

Gli sfondi 2560×1440 sono **pre-generati e inclusi nel repository**
(`configs/wallpapers/`): l'installazione li **copia** in pochi istanti, senza
rigenarli ogni volta. Sono stati creati una volta con
`scripts/generate-wallpapers.py` (Pillow: gradienti mesh, geometrie sottili,
grana e vignettatura). Nessun link esterno, nessuna licenza di terzi.

Rigenerazione manuale, se vuoi crearli da zero:

<details>
<summary>Rigenera gli sfondi</summary>

```bash
labwc-generate-wallpapers
```

</details>

Le immagini finiscono in `~/.local/share/labwc-q4os/wallpapers/`.

Al centro degli sfondi il logo **reverseloop-dev** ha sopra la scritta
**labwc-q4os rebirth**, allineata alla «r» e tono su tono con il tema.

| Nordic Cobalt | Muted Crimson | Sage Emerald |
|---|---|---|
| ![Logo centro Nordic Cobalt](preview/logo/nordic-cobalt.png) | ![Logo centro Muted Crimson](preview/logo/muted-crimson.png) | ![Logo centro Sage Emerald](preview/logo/sage-emerald.png) |

### Icone coordinate al tema

Ogni tema ha un set di icone SVG **originali**, moderne e stilizzate, disegnate
localmente e colorate con la palette attiva: blu per Nordic Cobalt, rosso
spento per Muted Crimson, verde salvia per Sage Emerald. Non vengono scaricate
da repository esterni, quindi non ci sono dubbi di licenza o link che possano
rompersi.

Al cambio tema il symlink `~/.local/share/icons/labwc-q4os` punta al set del
nuovo tema; Waybar viene riavviata. Se PCManFM era già aperto, chiudilo e
riaprilo per vedere subito le nuove icone.

![Icone dei tre temi](preview/icons.png)

---

### LookSwitcher per Trinity (solo Trinity)

Per il look classico **Windows** su Q4OS Trinity esiste **XPq4**, progetto
separato e di terze parti: <https://xpq4.sourceforge.io/>.

![LookSwitcher / temi Q4OS 1](preview/lookswitcher-1.png)
![LookSwitcher / temi Q4OS 2](preview/lookswitcher-2.png)
![LookSwitcher / temi Q4OS 3](preview/lookswitcher-3.jpg)

Se sul sistema è presente **Trinity** (la sessione classica di Q4OS), dopo la
scelta della shell l'installer chiede se installare **LookSwitcher**, il
selettore di temi del desktop Q4OS Trinity
([sito Q4OS](https://www.q4os.org/) · [q4os-trinity/q4os-desktop](https://github.com/q4os-trinity/q4os-desktop)),
con una breve descrizione. **Riguarda solo Trinity e non modifica labwc**, che
continua a usare i suoi tre temi blu/rosso/verde.

- pacchetto cercato: `lookswitcher-trinity`, fallback `lookswitcher`;
- se i repository Q4OS non lo forniscono, nessuna modifica e avviso;
- `--lookswitcher` / `--no-lookswitcher` per non ricevere la domanda;
- la domanda viene saltata se Trinity non è installato o con `--skip-apt`.

In aggiunta l'installer può scaricare **XPq4**, il progetto separato che porta
il look di Windows su Q4OS Trinity
([sito ufficiale](https://xpq4.sourceforge.io/) ·
[codice su SourceForge](https://sourceforge.net/p/xpq4/code/) ·
[mirror GitHub](https://github.com/pm427276/xpq4)). Il file
`setup_xpq4-trinity_5.6-a1.qsi` viene salvato sul **Desktop dell'utente** che
ha avviato lo script, nella cartella **`INSTALLER XPQ4`**.

**XPq4 non si installa da labwc**: per completare bisogna

1. uscire e scegliere la sessione **Trinity** al login;
2. aprire il Desktop e la cartella **`INSTALLER XPQ4`**;
3. avviare `setup_xpq4-trinity_5.6-a1.qsi` e seguire l'installer grafico.

Flag: `--xpq4` / `--no-xpq4`.

---

## Barra e launcher: Waybar + Fuzzel oppure Noctalia v5

| Waybar | Noctalia v5 |
|---|---|
| ![Barra Waybar](preview/bar-waybar.png) | ![Barra Noctalia](preview/bar-noctalia.png) |

Progetti: **Waybar** — <https://github.com/Alexays/Waybar> · **Noctalia** —
<https://github.com/noctalia-dev/noctalia> e <https://noctalia.dev/>.

Dopo la domanda sul touchscreen l'installer chiede come gestire barra,
launcher e notifiche. La scelta si può forzare con `--shell waybar|noctalia`
e si può cambiare in seguito rieseguendo l'installer con lo stesso flag.

| | **Waybar + Fuzzel** (default) | **Noctalia v5** |
|---|---|---|
| **Cosa è** | Componenti separati: Waybar, Fuzzel, Mako, swaybg | Una shell unica: barra, launcher, notifiche, centro di controllo, sfondo, lock |
| **Risorse** | Molto leggera su CPU, RAM e GPU; adatta a PC vecchi e VM | Nativa OpenGL ES, molto curata ma più esigente su RAM e GPU |
| **Grafica** | GTK3, colori del tema labwc-q4os | Pannelli e animazioni proprie, palette generata dallo sfondo |
| **Uso** | Ogni pezzo è indipendente; Fuzzel e Zenity servono anche agli strumenti del progetto | Esperienza integrata e moderna, con impostazioni grafiche unificate |
| **Installazione** | Pacchetti Debian standard | Repository APT di terze parti `pkg.noctalia.dev`, solo Debian/Q4OS amd64/arm64 |
| **Configurazione** | File del progetto (`configs/`) già pronti | `~/.config/noctalia/config.toml`, hot-reload |

In modalità Noctalia l'installer aggiunge il repository ufficiale del progetto
Noctalia, installa il pacchetto `noctalia`, imposta i tasti launcher
(`Super+D`, `Super+Spazio`, `Alt+F2`) su Noctalia e usa
`[theme] source = "wallpaper"` così la palette segue lo sfondo del tema attivo.
Imposta anche la **cartella sfondi del progetto**
(`~/.local/share/labwc-q4os/wallpapers`) come directory del picker Noctalia,
così i tre sfondi compaiono nella galleria; al login applica lo sfondo del tema
corrente. **Waybar, Mako e Fuzzel vengono rimossi** (con Fuzzel assente,
gli strumenti del progetto usano Zenity come selettore); `swaybg` resta solo
come sfondo immediato finché Noctalia non è pronta, poi viene fermato. Se
l'installazione di Noctalia fallisce (rete, architettura, repository non
raggiungibile) vengono reinstallati e attivati Waybar + Mako + swaybg, senza
interrompere il resto.

Per velocizzare il login su VM e reti lente, l'installer scrive anche
`~/.config/noctalia/99-labwc-q4os.toml` con `offline_mode = true`: niente
template/palette community, meteo o tassi di cambio all'avvio; la cartella
sfondi resta quella del progetto. Su macchine **senza adattatore Bluetooth**
il servizio `bluetooth` viene mascherato: BlueZ non può partire e senza questo
Noctalia aspetterebbe 25 secondi il D-Bus a ogni login. Con un adattatore il
servizio resta normale.

Se si sceglie **Waybar + Fuzzel** viene rimosso il
pacchetto `noctalia` e viceversa. Le configurazioni restano, così puoi cambiare idea
rieseguendo l'installer con `--shell`. La sessione avvia **una sola shell**:
al login viene fermata l'eventuale shell precedente. Un watchdog nel wrapper
di sessione controlla dopo pochi secondi che la barra scelta sia attiva; se
l'autostart non è partito, avvia `labwc-session-start` una volta. Così sfondo
e barra compaiono da soli, senza dover riaprire il selettore sfondi.

> Noctalia è un progetto indipendente: il repository APT è di terze parti.
> Se preferisci ridurre le dipendenze esterne, resta sul default
> Waybar + Fuzzel.

## Waybar

![Desktop completo con Waybar](preview/desktop-waybar-blue.png)

Moduli attivi:

| Modulo | Interazione |
|---|---|
| Launcher icona menu | Click: Fuzzel · tasto destro: App nel menu Labwc |
| Taskbar | Click: attiva · centrale: chiude · destro: fullscreen |
| Orologio | Click: calendario · tooltip: mese |
| Tray | Applicazioni di sistema |
| Audio | Click: `pavucontrol` |
| Rete | Click: `nm-connection-editor` |
| Batteria | Dettagli con `upower` (se presente) |
| CPU / RAM | Utilizzo in tempo reale |
| icona sessione | Click: menu sessione · destro: swaylock |

La posizione della barra (alto o basso) si sceglie da **Preferenze della
scrivania Labwc** ed è salvata in `~/.config/labwc/bar-position`: vale sia per
Waybar sia per Noctalia. Il **default è alto**; la scelta viene scritta anche
nella configurazione Noctalia (`99-labwc-q4os.toml`) e applicata via IPC con
retry. Passando da Noctalia a Waybar lo sfondo viene avviato e verificato prima
di fermare Noctalia, quindi non resta lo schermo nero; Waybar riprova una volta
se il primo avvio fallisce.

Il modulo workspace sperimentale (`wlr/workspaces`) non è incluso nel pacchetto
Waybar di Debian. La barra usa quindi la **taskbar** con le finestre aperte; per
cambiare desktop usa `Super + 1…4` (o la rotellina sul desktop).

File:

<details>
<summary>File di configurazione Waybar</summary>

```text
~/.config/waybar/config.jsonc
~/.config/waybar/style.css
```

</details>

Dopo una modifica: `Super + Shift + R`.

### Indicatore batteria in basso

Oltre al modulo batteria della Waybar, la scrivania mostra un piccolo
**indicatore in basso**: corpo della batteria che si riempie in base alla
percentuale, percentuale esatta e contorno con effetto **neon** nei colori del
tema. È trasparente, non ruba il focus e si posiziona a **sinistra**, **centro**
o **destra** (default: sinistra); su PC senza batteria non compare.

Si configura da **Preferenze della scrivania Labwc**, con il cambio applicato
subito:

- posizione: Sinistra / Centro / Destra;
- **Percentuale**: on/off (resta il disegno della batteria);
- **Icona**: on/off per mostrare o nascondere l'intero indicatore (icona e
  percentuale insieme), con `show_indicator` nel file di configurazione.

| Sinistra | Centro | Destra |
|---|---|---|
| ![Indicatore a sinistra](preview/battery-red-left.png) | ![Indicatore al centro](preview/battery-blue-center.png) | ![Indicatore a destra](preview/battery-green-right.png) |

File: `~/.config/labwc/battery-indicator.conf`.

---

## Fuzzel

File: `~/.config/fuzzel/fuzzel.ini`.

- icone abilitate;
- font Inter con fallback;
- bordo arrotondato, overlay centrato;
- colori del tema attivo.

Uso da terminale:

<details>
<summary>Esempi d'uso di Fuzzel</summary>

```bash
fuzzel
printf 'Voce 1\nVoce 2\n' | fuzzel --dmenu
scelta="$(printf 'Si\nNo\n' | fuzzel --dmenu --prompt='Confermi? ')"
```

</details>

### Aggiungere o togliere un link in Fuzzel

Fuzzel mostra i link come normali applicazioni `.desktop`. L'app **App in
Fuzzel** (`labwc-fuzzel-apps`, tasto destro → *TOOL reverseloop → App in Fuzzel*)
fa tutto dalla grafica: nome, comando con selettore file, commento e **scelta
dell'icona** dal set installato o da un PNG/SVG.

![App in Fuzzel](preview/fuzzel-apps.png)

La rimozione è limitata alle voci create dall'utente in
`~/.local/share/applications`: le applicazioni di sistema in
`/usr/share/applications` non vengono mai toccate. Se una voce utente copre
un'app di sistema, l'app avvisa che rimuovendola ricompare quella di sistema.

Da terminale:

<details>
<summary>Comandi di App in Fuzzel</summary>

```bash
labwc-fuzzel-apps --list
labwc-fuzzel-apps --add "Mio link" --exec "xdg-open https://example.com" \
    --icon web-browser --comment "Sito preferito"
labwc-fuzzel-apps --remove mio-link.desktop
```

</details>

Aggiunta manuale, se preferisci:

<details>
<summary>File .desktop manuale</summary>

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

</details>

<details>
<summary>Aggiorna il database delle app</summary>

```bash
update-desktop-database ~/.local/share/applications
```

</details>

Il link appare in Fuzzel e nella categoria **Internet** del menu desktop.

---

## Menu del tasto destro

Il menu e' generato dinamicamente da `scripts/render-menu.py` leggendo i file
`.desktop` installati:

1. **★ App preferite** — scelte dall'utente, in cima al menu.
2. **Categorie** — Internet, Multimedia, Grafica, Ufficio, Sviluppo, Giochi,
   Istruzione, Scienza, Sistema, Impostazioni, Accessori, Altre applicazioni.
   Il sottomenu **Impostazioni** raggruppa le app in **Aspetto e desktop**,
   **Schermo e hardware**, **Sistema e sessione** e **Altre impostazioni**.
3. **TOOL reverseloop** — poche voci in chiaro (AVVIA CAGE, Preferenze della
   scrivania, Aiuto) e sottomenu **App e menu**, **Cambia tema**,
   **Desktop 1–4**, **Schermo e monitor**, **Sessione**, **Sistema e
   diagnostica**. Così il menu resta corto e le ultime voci non vengono
   tagliate.

### Sottomenu di TOOL reverseloop

| App e menu | Cambia tema | Desktop 1–4 |
|---|---|---|
| ![App e menu](preview/menu-app.png) | ![Cambia tema](preview/menu-theme.png) | ![Desktop 1–4](preview/menu-desktop.png) |

| Schermo e monitor | Sessione | Sistema e diagnostica |
|---|---|---|
| ![Schermo e monitor](preview/menu-screen.png) | ![Sessione](preview/menu-session.png) | ![Sistema e diagnostica](preview/menu-system.png) |

Il menu si aggiorna **da solo**: `labwc-menu-watch` sorveglia le directory
`.desktop` e, quando installi o rimuovi un’app, rigenera `menu.xml` e ricarica
labwc. Per esempio VLC compare subito in **Multimedia**; un’app senza categoria
nota finisce in **Altre applicazioni**.

In **Sistema** è presente anche **Q4OS Software Centre** (il centro software
grafico originale di Q4OS/Trinity, `/usr/bin/swcentre.exu`) quando installato:
la sua voce `.desktop` è riservata a TDE, ma labwc la aggiunge comunque così
puoi installare applicazioni graficamente.

### App nel menu, preferite e categorie

Fuzzel **non supporta menu contestuali per singola voce**: il tasto destro su
un'app dentro Fuzzel non può essere intercettato. Per ottenere la stessa
funzione c'è **App nel menu Labwc** (`labwc-app-manager`), apribile da:

- tasto destro sull'icona launcher di Waybar;
- menu desktop → **TOOL reverseloop → Gestisci app e preferite**;
- ricerca Fuzzel: “App nel menu Labwc”.

Qui il **tasto destro su una riga** permette di:

- **Aprire** l'app;
- **Aggiungere ai preferiti**;
- **Spostare in categoria** (Multimedia, Internet, Grafica, Ufficio, ...);
- **Rimuovere dai preferiti**;
- **Ripristinare la categoria automatica**.

La rimozione delle preferite si fa **solo da questa app**: il sottomenu
“Rimuovi dai preferiti...” è stato rimosso dal menu desktop. In basso
nell'app c'è il promemoria: *pulsante destro su un'app per le opzioni*.

### Preferenze della scrivania e desktop

Tasto destro → **TOOL reverseloop → Preferenze della scrivania Labwc** apre un unico
pannello per:

- scegliere il tema e quindi icone, Waybar, Fuzzel, sfondo;
- impostare la tastiera `it`, `us` o `it,us`;
- selezionare i desktop **1–4**;
- scegliere la **posizione dell'indicatore batteria** (sinistra, centro,
  destra), se mostrare la percentuale e se mostrare l'icona;
- scegliere se la barra di **Waybar o Noctalia** sta in **alto o in basso**;
- attivare o disattivare **cronologia appunti**, **indicatore batteria** e
  **controllo aggiornamenti all'avvio**;
- aprire ZRAM, aggiornamenti, App nel menu e aiuto.

La Waybar mostra inoltre l'indicatore **`[1] 2 3 4`**: click sull'indicatore per
scegliere il desktop. I desktop restano selezionabili anche con `Super + 1…4` e
con la rotellina sul desktop.

### Scala dello schermo

**TOOL reverseloop → Schermo e monitor → Scala dimensioni dello schermo**
(comando `labwc-screen-scaler`) apre il port in **Rust** del *Screen scaling*
di Q4OS, riscritto per Wayland/labwc. La logica è quella originale: rileva il
DPI del monitor primario da `wlr-randr`, **due slider identici** da **0 a 20**
con **10 = 1.0×** al centro: il primo per le **finestre**, il secondo per il
**menu**. Opzioni avanzate con righello in cm e anteprima, pulsanti
**Defaults / Apply / Cancel**. Sotto 10 si rimpicciolisce, sopra 10 si
ingrandisce. Il menu e i titoli delle finestre vengono riscritti in
`~/.config/labwc/rc.xml` e `~/.config/labwc/themerc-override`, quindi il
cambio vale anche per il menu del tasto destro.

- **Apply** salva la scala in `~/.config/labwc/screen-scale.conf` e aggiorna il
  blocco gestito dentro `~/.config/labwc/environment` (`Xft.dpi`, `GDK_SCALE`,
  `GDK_DPI_SCALE`, `QT_SCALE_FACTOR`, `XCURSOR_SIZE`). Le modifiche valgono al
  login successivo, come nel tool TDE originale.
- **Defaults** chiede conferma e riporta tutto ai valori di sistema.
- Da terminale: `labwc-screen-scaler --status`, `--probe`, `--apply 8`
  (valore 8 = 0.8×), `--reset`, `--self-test`.

Il tool è compilato dall'installer con `rustc` (nessuna dipendenza oltre a GTK3,
già presente): il sorgente è `tools/labwc-screen-scaler.rs`.

Le finestre usano decorazioni lato server di labwc con i tre pulsanti classici
**riduci a icona, ingrandisci, chiudi**; `GTK_CSD=0` evita che le app GTK
sostituiscano la barra con decorazioni client-side.

![App nel menu Labwc](preview/app-manager.png)

![Menu contestuale tasto destro](preview/app-manager-context.png)

### Aggiungere o rimuovere app

Tasto destro → **TOOL reverseloop** → **Gestisci app e preferite**
(oppure `Super + Shift + M` per l'editor rapido Fuzzel).

L'editor usa Fuzzel (`--dmenu`) su Wayland, con fallback a Zenity e Whiptail.
Legge:

- `/usr/share/applications`
- `/usr/local/share/applications`
- `~/.local/share/applications`
- esportazioni Flatpak
- Snap desktop entries

Ad ogni modifica:

1. `~/.config/labwc/favorites.tsv` viene aggiornato;
2. `menu.xml` viene rigenerato;
3. `labwc --reconfigure` applica il menu immediatamente.

`favorites.tsv` sopravvive agli aggiornamenti e alle reinstallazioni.
Il menu e' già aggiornato: non serve riavviare la sessione.

### Ricarica manuale

Voce **Ricarica menu e desktop** oppure `Super + Shift + R`:

- `labwc --reconfigure`;
- riavvio di Waybar;
- `makoctl reload`.

---

## Browser, estensioni e qpdfview

L'installer permette di scegliere con una breve descrizione:

1. **Chromium** — motore di Chrome, massima compatibilità con le web app;
   estensioni dal Chrome Web Store. Usa più RAM: scegli questo se le web app
   devono funzionare senza sorprese.
2. **Firefox ESR** (`firefox-esr`) — Firefox stabile e leggero: più privacy,
   estensioni dal catalogo Mozilla e meno RAM di Chromium. Consigliato sui PC
   datati.
3. **Entrambi** — installa Chromium e Firefox ESR, ognuno con le sue estensioni.
4. **Nessuno** — non installa e non modifica nessun browser.

Il browser scelto **non viene reinstallato** se è già presente. Se scegli un
browser diverso da quello già installato, l'installer chiede se **disinstallare
l'altro** (default: no). Con `--yes` o aggiornamento rapido non viene rimosso
nulla.

**Chromium** usa la policy
`/etc/chromium/policies/managed/labwc-q4os-extensions.json` e al primo avvio
installa dal Chrome Web Store:

- **uBlock Origin Lite** (`ddkjiahejlhfcafbddmgiahcphecmpfh`);
- **Privacy Badger** (`pkehgijcmpdhfbdbbnkijodmdjhbjlgp`);
- **enhanced-h264ify** (`omkfmpieigblcllmkgbflkikinpkodlk`).

| uBlock Origin Lite | Privacy Badger | enhanced-h264ify |
|---|---|---|
| ![uBlock Origin Lite](preview/addon-ublock-origin-lite.png) | ![Privacy Badger](preview/addon-privacy-badger.png) | ![enhanced-h264ify](preview/addon-enhanced-h264ify.png) |

**Firefox ESR** arriva dal repository Debian; il comando è `firefox-esr`. La
policy in `/etc/firefox-esr/policies/policies.json` (copiata anche in
`/usr/share/firefox-esr/distribution/`) aggiunge dal catalogo Mozilla:

- **uBlock Origin** (`uBlock0@raymondhill.net`);
- **Privacy Badger** (`jid1-MnnxcxisBPnSXQ@jetpack`);
- **enhanced-h264ify** (`9a41dee2-b924-4161-a971-7fb35c053a4a`).

In più limita i processi web a **2** (`dom.ipc.processCount`) e scarica le
schede in background quando la RAM è bassa
(`browser.tabs.unloadOnLowMemory`): meno memoria usata, a costo di un
isolamento leggermente minore tra le schede.

Entrambi i browser ricevono il preferito **YouTube 360p** (`https://youtube.it/`).
In Chromium l'estensione locale imposta la qualità a 360p; in Firefox ESR viene
installata la stessa estensione come XPI nella cartella `distribution`.

**enhanced-h264ify** è l'addon per i video. Di default blocca **AV1**, **VP9** e
**VP8** su YouTube: il sito serve così il flusso **H.264** (`avc1`), che quasi
tutte le GPU degli ultimi 15 anni decodificano in hardware. I **60fps** restano
attivi. Se il PC fatica ancora, apri l'icona dell'estensione e spunta
**Block 60fps**. Verifica: tasto destro sul player YouTube → **Statistiche per
nerd** → **Codecs** deve mostrare `avc1`, non `av01` o `vp09`. Se il browser è
aperto durante l'installazione, chiudilo e riaprilo per applicare la policy.

Flag: `--browser chromium|firefox|none`; restano validi `--chromium`,
`--firefox`, `--no-chromium` e `--no-browser`. Con `--skip-apt` il browser
non può essere installato, ma le estensioni vengono configurate se è già
presente.

Per YouTube è stato scelto **FreeTube**: client con interfaccia grafica,
installato dal pacchetto ufficiale `.deb`. È l’unica app YouTube inclusa:
niente SMTube o lettori WebKit obsoleti.

Per Chromium e Firefox ESR vengono creati due collegamenti: uno normale e uno
con suffisso **(cage)**, che usa lo stesso meccanismo a schermo intero. Se
scegli entrambi i browser, l’installer installa e configura entrambi.

Flag: `--freetube` / `--no-freetube`; `--both-browsers` per Chromium e
Firefox ESR insieme.

Firefox ESR arriva dal repository Debian e si aggiorna con
`apt update && apt upgrade`; Noctalia usa il repository APT del progetto.
Dopo un aggiornamento si aggiornano anche browser e shell.

**qpdfview** è proposto come lettore PDF leggero, adatto ai PC vecchi:
l'installer chiede se installarlo, non lo reinstalla se c'è già e non tocca le
associazioni dei file. Flag: `--qpdfview` / `--no-qpdfview`; con `--skip-apt`
la domanda non installa nulla.


## Cage e FreeTube

### AVVIA CAGE e tasti volume

I tasti **volume su/giù/mute** vengono intercettati da `keyd` e funzionano
anche dentro Cage.

**Cos’è Cage e perché lo uso.** labwc è il desktop normale: barra, menu,
finestre, sfondo. **Cage** invece è un compositore minimale che mostra **una
sola applicazione a tutto schermo**, senza barra, senza menu e senza desktop.
Quando si avvia un’app in Cage, labwc viene **chiuso davvero** (non è una
finestra a schermo intero dentro labwc): restano in memoria solo Cage e l’app.
Ho scelto Cage per i PC vecchi e i Chromebook con poca RAM: un video o un
browser occupano quasi tutta la memoria disponibile, quindi Cage toglie di
mezzo tutto il resto. Alla chiusura dell’app, labwc riparte da solo. Poiché
labwc viene chiuso, **salva i documenti prima**: le modifiche non salvate
vanno perse.

Progetti: **Cage** — <https://github.com/cage-kiosk/cage> · **labwc** —
<https://github.com/labwc/labwc> e <https://labwc.github.io/>.

Nel menu **TOOL reverseloop** la voce **AVVIA CAGE** chiude labwc e apre una
console dentro Cage: da lì si avviano direttamente:

<details>
<summary>Comandi per avviare app in Cage</summary>

```
chromium
firefox-esr
labwc-freetube-cage    # FreeTube con pulsante X o Ctrl+Shift+Q
```

</details>

Con i collegamenti **(cage)** labwc viene chiuso, l’app parte in Cage e, alla
chiusura, labwc riparte automaticamente. Dopo un aggiornamento dello script
serve **un logout/login una volta** per caricare il nuovo wrapper di sessione;
fino ad allora Cage usa il fallback annidato. La voce **FreeTube (cage)** chiede conferma prima
di chiudere labwc. Se lanci `cage` manualmente da una console, invece, resti
nella shell: usa `labwc-return` o `Ctrl+Alt+F1`.

Nella console di **AVVIA CAGE**, digitare `exit` chiude **definitivamente**
Cage e tutte le app rimaste, esattamente come la X di FreeTube: il wrapper di
sessione termina l’albero di processi e labwc riparte. Non serve più
`labwc-return` per questo caso. Salva i documenti aperti prima di uscire.

![Cage pura con shell nera](preview/cage-black.png)

**Stato della Batteria in Cage (Ctrl+Alt+B).** Le app avviate in Cage — dal menu, dai
collegamenti *(cage)* o a mano con `labwc-cage` — passano da `labwc-cage-app`.
In Cage non esiste layer-shell e c'è un solo client, quindi il HUD viene
disegnato **dentro l'app** (`labwc-cage-hud`): Chromium, Chrome, Brave, Edge,
Vivaldi, Opera e FreeTube usano il **DevTools locale** su `127.0.0.1`;
**Firefox** usa il suo **WebDriver BiDi** (`--remote-debugging-port`).
Il riquadro è **visibile all'avvio** in basso a sinistra, con batteria,
percentuale e la combinazione accanto: `clicca o Ctrl+Alt+B per nascondere`. 
Un **clic sul riquadro** lo ritrae verso sinistra con
un'animazione e lascia a vista una **linguetta** sottile; un clic sulla
linguetta lo riapre. Per tastiera **Ctrl+Alt+B** (e `Ctrl+.` come alias); dove
Alt+lettera apre i menu (Firefox) vale **Ctrl+Shift+.** (Ctrl+>).

**Addon batteria (Firefox e Chromium).** L'installer aggiunge anche un addon
(`addons/battery-hud`) che disegna lo stesso HUD **dentro ogni pagina**,
indipendente dal DevTools: mostra percentuale, stato di carica e **durata
stimata** (`≈ 3h 20m`, oppure `≈ 1h 10m al pieno` in carica).

**Mouse in Cage.** Cage su DRM (accesso diretto alla scheda video) legge
direttamente mouse e tastiera: serve il backend `libinput` accanto a `drm` (`WLR_BACKENDS=drm,libinput`) e l’utente nel
gruppo `input`. L’installer aggiunge il gruppo quando installa Cage e usa il
cursore software. Serve un logout/login una volta dopo l’aggiornamento; senza
uno dei due requisiti le app in Cage non ricevono il puntatore, anche se Cage
si avvia.

**Touchpad.** Tap a due dita invia il **tasto destro**. Il click fisico usa
le aree del touchpad: **in basso a sinistra = sinistro**, **in basso a destra
= destro** (`tapButtonMap lrm`, `clickMethod buttonAreas`); vale anche per il
touchpad “Elan Touchpad” dei Chromebook. È configurato in `rc.xml` e si
applica con `labwc --reconfigure` o al login.

**Touchscreen.** Un dito è il click sinistro nativo. **Due dita = tasto
destro**, **tre dita = Esc**: serve a uscire dallo schermo intero di FreeTube
o del browser, sia in labwc sia in Cage, senza tastiera. Funziona tramite
`labwc-touch-tap` e `/dev/uinput` (un dispositivo virtuale; l’installer dà
accesso al gruppo `input`).

**Tornare a labwc dopo Cage.** Se lanci `cage` manualmente dalla console, il
wrapper mostra le istruzioni prima e dopo l'app. Dalla console non lanciare
`labwc`: il compositore è ancora attivo e il DRM risulta occupato. Usa:

<details>
<summary>Torna a labwc</summary>

```bash
labwc-return
```

</details>

Nella console di **AVVIA CAGE** basta invece `exit`: Cage e le app rimaste
vengono chiusi e labwc riparte da solo, come con la X di FreeTube.

In alternativa `Ctrl+Alt+F1` riporta al VT di labwc. `labwc-return` rileva il VT
della sessione attiva e ci ritorna; se labwc non è più attivo, riavvia SDDM.

### FreeTube e Cage

![FreeTube in Cage con HUD batteria](preview/freetube-cage-battery.png)

FreeTube viene installato dal **repository APT dedicato** (GHaaAPT) o dal
pacchetto ufficiale GitHub: circa **100 MB**, niente Flatpak/Flathub. Se
FreeTube è già installato **non viene reinstallato**: l’installer confronta la
versione del PC con quella del repo e aggiorna solo se quella del PC è più
vecchia (nessun downgrade). 

L’installer chiede se installarlo e crea **due** collegamenti, come per i browser:
**FreeTube** apre FreeTube in labwc con la normale X della finestra;
**FreeTube (cage)** chiede conferma (avvisa che labwc verrà chiuso e che i
file non salvati andranno persi), avvia FreeTube a schermo intero in Cage e
mostra una **X in alto a destra** per chiuderlo; alla chiusura labwc riparte
automaticamente. La X resta sempre in primo piano, anche durante la
riproduzione a schermo intero, sopra i menu e i dialoghi. In alternativa
funzionano **Ctrl+Shift+Q** e **Alt+F4**. 

> ### Trasparenza: FreeTube è software di terze parti
>
> **FreeTube è un software libero/open source di terze parti**, sviluppato dal
> progetto FreeTube. **Non è un prodotto di Google o YouTube**, non è
> affiliato né approvato da Google/YouTube e non è un prodotto di
> reverseloop-dev o di labwc-q4os.
>
> labwc-q4os si limita a **installarlo e integrarlo** con Cage e con il
> pulsante di chiusura: non ne controlliamo il codice, non ne siamo
> responsabili e non forniamo garanzie sul suo funzionamento o sui contenuti
> visualizzati.
>
> - Sito ufficiale: <https://freetubeapp.io/>
> - Codice e progetto: <https://github.com/FreeTubeApp/FreeTube>
> - Licenza del progetto FreeTube: vedere il repository ufficiale.

## Touchscreen

Durante l'installazione lo script chiede se il PC ha un touchscreen; il
default è **sì** quando `labwc-touchscreen` trova un device con
`INPUT_PROP_DIRECT`. `--touch` / `--no-touch` saltano la domanda.

Con il touchscreen attivo l'installer:

- all'avvio avvia `wvkbd-mobintl --hidden` e `lisgd`: **swipe dal bordo
  inferiore verso l'alto** mostra/nasconde la tastiera con `SIGRTMIN`.


## Risparmio energetico (TLP)

L’installer installa e abilita **TLP** (`tlp`, `tlp-rdw`) sui portatili, se non
è già presente un altro gestore (`power-profiles-daemon`, `auto-cpufreq`).
TLP è un servizio **systemd di sistema**: resta attivo anche in **Cage**, dove
labwc è chiuso, e non viene fermato dal cambio di sessione.


Se un altro gestore energetico è installato, TLP non viene toccato: due
gestori insieme si sovrascriverebbero a vicenda.

## ZRAM — memoria compressa

Pannello grafico: tasto destro → **TOOL reverseloop** → **ZRAM — memoria
compressa**, oppure `labwc-zram`.

Mostra in tempo reale:

- stato **attivo / non attivo** e avvio automatico del servizio `zramswap`;
- barra della RAM di sistema e barra dello swap su zram;
- rapporto di compressione e RAM realmente occupata da zram;
- grafico dell'occupazione degli ultimi 3 minuti;
- dispositivo, algoritmo (`zstd`), dimensione, `vm.swappiness`.

Pulsanti **Attiva zram** e **Disattiva zram**: eseguono `systemctl
enable/disable --now zramswap` tramite `pkexec` e l'agente polkit della
sessione. L'attivazione abilita anche zram all'avvio.

Da terminale:

<details>
<summary>Comandi ZRAM</summary>

```bash
labwc-zram --status
labwc-zram --enable
labwc-zram --disable
```

</details>

Configurazione: `/etc/default/zramswap` (`ALGO=zstd`, `PERCENT=50`,
`PRIORITY=100`). L'installer scrive sempre questa configurazione, anche se
scegli di non attivare subito zram.

![Pannello ZRAM](preview/zram.png)

> Nota: il pannello è stato verificato in ambiente Debian 13 con Python
> PyGObject/GTK3. Se GTK non è disponibile, `labwc-zram --status` resta
> utilizzabile e l'installer segnala la dipendenza mancante.

---

## Login e tastiera

Se il sistema usa **TDM**, l'installer propone di passare a **SDDM** (default
sì; `--keep-tdm` per restare su TDM). Con SDDM vengono installate **tre
schermate di login complete**, ognuna con layout e stile diversi:

| Tema | Colore | Layout |
|---|---|---|
| **Aurora Card** | blu | card di vetro centrale, aurora animata, griglia di punti |
| **Split Studio** | rosso tenue | pannello laterale con orologio grande, form a destra, spigoli netti |
| **Bottom Dock** | verde salvia | barra orizzontale in basso, alone radiale, form compatto |

Tutte hanno selettore **utente** e **sessione** (Trinity/TDE e Labwc), campo
password, orologio e data in italiano, pulsanti Spegni/Riavvia/Sospendi e
l'indicazione **Tastiera: IT**. La sessione **Labwc è preselezionata**.

| Aurora Card (blu) | Split Studio (rosso) | Bottom Dock (verde) |
|---|---|---|
| ![Aurora Card](preview/login-aurora-card.png) | ![Split Studio](preview/login-split-studio.png) | ![Bottom Dock](preview/login-bottom-dock.png) |

**Sincronizzazione con lo sfondo.** Nelle Preferenze c'è lo switch *Login con
gli stessi colori dello sfondo*: quando è attivo, cambiare tema desktop
(blu/rosso/verde) aggiorna automaticamente anche il login. Lo switch si trova
nello stesso pannello del cambio sfondo. Per scegliere una schermata diversa
dal tema, usa l'app **Schermata di login** (menu del tasto destro):

<details>
<summary>Comandi di Schermata di login</summary>

```bash
labwc-login-theme              # grafica: tre anteprime + switch
labwc-login-theme --show       # stato in JSON
labwc-login-theme --apply muted-crimson
```

</details>

L'applicazione al login richiede la password di root una sola volta
(`pkexec`); il cambio diventa effettivo al login successivo.

Al centro dello sfondo, dietro le card, il **logo reverseloop-dev** compare
**una sola volta, grande e centrato**, con **2 cm di margine a sinistra e a
destra**: monocromatico, tinto con il colore del tema (blu `#3b82f6`,
rosso `#c0565b`, verde `#4d9375`) e molto trasparente. Sopra la scritta
**reverseloop-dev** compare **labwc-q4os rebirth**, allineata alla «r». Il PNG si genera in
`/usr/share/labwc-q4os/login-themes/<tema>/logo-pattern.png` con
`scripts/generate-login-logo.py` (Pillow, stessa maschera di luminanza degli
sfondi, seed fisso per tema: il risultato è sempre identico).

![App Schermata di login](preview/login-theme-gui.png)

### Se il login era Plasma o Breeze

Se SDDM era configurato dal desktop **Plasma** (tema Breeze o greeter Wayland),
l'installer lo rileva e scrive `/etc/sddm.conf.d/zz-labwc-q4os.conf`: essendo
l'ultimo drop-in, prevale sui file di Plasma e forza tema `labwc-q4os`,
`DisplayServer=x11` e sessione `labwc.desktop`.

La sessione Labwc usa anche un piccolo wrapper
`/usr/local/libexec/labwc-q4os/labwc-session`: imposta `HOME` e le variabili
XDG corrette, ripara la configurazione se manca (`labwc-doctor --fix`) e scrive
l'esito in `~/.local/state/labwc-q4os/session.log`. Il watchdog avvia Waybar o
Noctalia se non sono attive, senza ricaricare il desktop a ogni login: la
ricarica automatica con popup è stata rimossa perché superflua. Se serve,
**Ricarica menu e desktop** resta disponibile dal menu e con `Super+Shift+R`.

Se dopo l'installazione il login mostra ancora Plasma:

<details>
<summary>Riavvia SDDM e controlla i file</summary>

```bash
sudo systemctl restart sddm
# controllo dei file:
grep -R "Current=" /etc/sddm.conf /etc/sddm.conf.d 2>/dev/null
cat /usr/share/wayland-sessions/labwc.desktop
```

</details>

Se scegli di mantenere TDM, il tema SDDM viene comunque installato ma non
usato: TDM non supporta le sessioni Wayland. In quel caso avvia
`labwc` da TTY o reinstalla con `./install.sh --sddm`.

### Tastiera italiana e layout di login

La tastiera del login è **IT** per impostazione predefinita. L'installer usa
`localectl`, `/etc/default/keyboard` e un fallback in
`/etc/X11/xorg.conf.d/00-keyboard.conf` per SDDM (X11); labwc usa
`XKB_DEFAULT_LAYOUT=it`.

Durante l'installazione viene rilevato il layout del sistema e della lingua:
con locale italiano il default è **`it`**, ma si può scegliere anche `us` o
`it,us` (Alt+Shift per passare da uno all'altro).

<details>
<summary>Comandi per il layout di login</summary>

```bash
./install.sh --keyboard it
./install.sh --keyboard it,us
```

</details>

Vengono configurati:

- `~/.config/labwc/environment` → `XKB_DEFAULT_LAYOUT=it` (e opzioni di switch);
- `/etc/default/keyboard` e `localectl` → layout del login/console (TDM, SDDM, TTY).

Per modificare solo labwc:

<details>
<summary>Modifica solo labwc</summary>

```text
~/.config/labwc/environment
  XKB_DEFAULT_LAYOUT=it
  # XKB_DEFAULT_OPTIONS=grp:alt_shift_toggle   # solo per it,us
```

</details>

Poi `Super+Shift+R` o `labwc --reconfigure`. Per il login:

<details>
<summary>Layout del login e della console</summary>

```bash
sudo localectl set-keyboard-layout it
# oppure
sudo dpkg-reconfigure keyboard-configuration
```

</details>

---

## Controllo aggiornamenti

Il controllo si attiva o disattiva da **Preferenze → Avvio sessione**.
All'avvio di labwc, **se è abilitato**, `labwc-update-check` attende la
connessione internet e confronta:

- la versione installata in `~/.local/share/labwc-q4os/version-info`;
- la versione online `VERSION` del repository GitHub.

Se la versione online è più recente compare un **popup** con
installata/disponibile che **si chiude da solo dopo 15 secondi**. Sotto il
testo ci sono tre pulsanti:

- **Chiudi** → chiude subito il popup senza fare nulla;
- **Copia stringa shell** → copia negli appunti il comando bootstrap;
- **Apri app per aggiornare** → apre il pannello (`labwc-update-gui`) e avvia
  il terminale con il comando di aggiornamento.

<details>
<summary>Comando bootstrap copiato dal popup</summary>

```bash
curl -fsSL --proto '=https' --proto-redir '=https' --tlsv1.2 https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh | bash
```

</details>

L'aggiornamento è **interattivo**: `labwc-update-run` apre Terminator (o foot,
x-terminal-emulator, konsole) ed esegue subito
`curl -fsSL .../bootstrap.sh | bash`. L'installer **rifà tutte le domande**
(tema, shell Waybar/Fuzzel o Noctalia, touchscreen, LookSwitcher, XPq4, SDDM), quindi
le nuove scelte vengono applicate. Il terminale resta aperto alla fine per
leggere eventuali errori.

Se non è disponibile alcun terminale grafico, il pannello usa il vecchio
aggiornamento in-app (`pkexec` + barra di avanzamento + log) come fallback.
Il controllo non installa nulla da solo: l'aggiornamento parte sempre da
un'azione esplicita dell'utente. Se GTK non è disponibile, viene usata una
notifica Mako persistente.

![Popup di aggiornamento](preview/update-popup.png)

Il controllo ha un pannello dedicato:
tasto destro → **TOOL reverseloop → Controlli aggiornamenti script labwc-q4os**
(`labwc-update-gui`), separato da ZRAM.

![Pannello aggiornamenti](preview/update-gui.png)

- check **Controlla aggiornamenti all'avvio** → l'utente normale può
  **disattivare** subito; per **riattivare** serve la password di root
  (`pkexec` + helper installato root-owned);
- intervallo predefinito **6 ore**, modificabile da 1 a 24 ore;
- **Aggiorna ora** → prima esegue un controllo versione; se la versione
  installata è uguale a quella online mostra un avviso “già installata”, se è
  nuova chiede se copiare il comando o aprirlo nel terminale (dove l'installer
  rifà le domande);
- **Controlla ora** → verifica immediata;
- **Copia comando** → copia il bootstrap negli appunti;
- **Apri repository**;
- stato ultimo controllo / nuova versione visibile nel pannello.

Da terminale:

<details>
<summary>Comandi di update-check</summary>

```bash
labwc-update-check --status
labwc-update-check --once
labwc-update-check --enable    # chiede la password di root
labwc-update-check --disable   # disattivazione utente, senza password
labwc-update-check --set-interval 21600
```

</details>

Lo stato è salvato in:

<details>
<summary>File di stato degli aggiornamenti</summary>

```text
/etc/labwc-q4os/update-check.enabled        # flag root
~/.config/labwc/update-check.disabled       # disattivazione utente
~/.config/labwc/update-check.interval       # intervallo in secondi
~/.local/state/labwc-q4os/update-status.json
```

</details>

---

## Backup e ripristino

Ogni aggiornamento mette da parte la fotografia della configurazione com'era
*prima* di essere toccata. L'installer conserva gli ultimi **tre backup
completi**: i più vecchi vengono rimossi solo dopo che il nuovo è stato scritto.

- **Dove**: `~/.local/state/labwc-q4os/backups/`.
- **Quando**: all'inizio dell'installazione, prima che l'installer scriva
  qualsiasi file.
- **Cosa salva**: tutte le configurazioni che l'installer può modificare —
  `labwc`, `waybar`, `fuzzel`, `mako`, `wlogout`, `gtk-3.0`, `gtk-4.0` in
  `~/.config`, le scorciatoie `.desktop` del progetto e i file di sistema
  (GRUB, tastiera, zramswap, sysctl, keyd, policy di Chromium e Firefox).

<img src="preview/install-backups.png" alt="Backup: ultimi tre disponibili" width="640">

**Ripristino selezionabile.** `./install.sh --list-backups` elenca le
generazioni; `./install.sh --restore ID` ripristina quella scelta. Senza ID
usa l'ultima. È anche la **prima domanda** dell'installer, default **No**:

<details>
<summary>Prompt di ripristino</summary>

```text
Ripristinare la configurazione dall'ultimo backup? [s/N]   -> No
```

</details>

![La domanda di ripristino nell'installer](preview/backup-prompt.png)

Rispondendo **sì** — oppure con `./install.sh --restore` — tutti i file
registrati nel backup tornano al loro posto e lo script **termina senza
installare nulla**. `--no-restore` salta la domanda; `--yes` non chiede nulla.
Dopo il ripristino, esci e rientra nella sessione per applicare la
configurazione.

<details>
<summary>Dettagli tecnici (manifest, formati vecchi, permessi)</summary>

Il backup contiene un `manifest.tsv` con una riga per voce:
`tipo<TAB>percorso_nel_backup<TAB>percorso_originale`. Il ripristino usa il
manifest, quindi copre **tutti i file interpellati** e non solo `~/.config`:
cartelle (sostituite in blocco) e singoli file di sistema (scritti con `sudo`).
I backup creati dalle versioni precedenti, senza manifest, vengono riconosciuti
dai nomi noti (`config/*`, `system/grub.default`, `system/keyboard`,
`system/zramswap`, `system/99-labwc-performance.conf`,
`system/keyd-default.conf`, `system/zz-labwc-q4os-chromium`,
`system/labwc-q4os-extensions.json`,
`system/firefox-esr-distribution-policies.json`).

La nuova copia viene preparata, marcata `.complete` e solo dopo la retention
rimuove le generazioni oltre le tre (`backup_ensure` → `backup_finalize` →
`prune_backups`), così un aggiornamento interrotto non lascia mai il sistema
senza backup. Il ripristino **sovrascrive** lo stato attuale con quello del
backup: le modifiche fatte dopo l'ultimo aggiornamento vanno perse.

</details>

## Labwc Doctor

Controlli automatici e riparazione:

<details>
<summary>Comandi di Labwc Doctor</summary>

```bash
labwc-doctor
labwc-doctor --fix
labwc-doctor --fix-system
```

</details>

![Labwc Doctor](preview/doctor.png)

Verifica:

- labwc e versione minima;
- comandi essenziali e opzionali;
- `/dev/dri`, sessione Wayland e processi Waybar/Mako/swaybg;
- `XDG_RUNTIME_DIR` e permessi;
- XML di `rc.xml` e `menu.xml`, JSON di Waybar, token CSS non risolti;
- tema, sfondo, menu, preferite, Waybar, Fuzzel, Mako, wlogout;
- sessione `/usr/share/wayland-sessions/labwc.desktop`;
- display manager e supporto Wayland;
- XWayland e portali;
- zram, `vm.swappiness`, `vm.vfs_cache_pressure`;
- errori recenti in `~/.local/state/labwc-q4os/session.log`.

`--fix` ripristina i file utente mancanti dai template, rigenera tema e menu,
ricrea lo sfondo e ricarica il desktop. `--fix-system` ripristina anche la
sessione Wayland con `sudo`. Dal menu: **TOOL reverseloop → Diagnostica e
ripara desktop**.

---

## Aiuto integrato

`Super + Shift + H`, doppio clic sinistro sul desktop, oppure tasto destro →
**Aiuto, scorciatoie e sistema**, apre una guida italiana con:

- tutti i tasti rapidi;
- uso di Fuzzel e modalità `--dmenu`;
- percorso e scopo di ogni file di configurazione;
- esempi per modificare `rc.xml`, `style.css`, `fuzzel.ini`, `mako/config`,
  `autostart` e `environment`;
- comandi di ricarica e troubleshooting;
- gestione screenshot e cronologia appunti;
- versione script, data di installazione, versioni delle app, tema, sessione
  e link al repository.

Il file sorgente è `~/.config/labwc/help.txt`.

![Guida integrata di labwc](preview/help.png)

---

## Struttura del repository

<details>
<summary>Struttura del repository</summary>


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
│   ├── labwc-terminal             # foot o Terminator, scelta utente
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

## File installati

<details>
<summary>File installati</summary>


Configurazione utente:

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

Dati e strumenti:

```text
~/.local/share/labwc-q4os/{themes,templates,wallpapers,scripts}
~/.local/bin/labwc-*
~/.local/state/labwc-q4os/session.log
~/.local/state/labwc-q4os/update-status.json
~/.config/labwc/update-check.enabled
~/.config/labwc/terminal
~/.config/labwc/session-options.conf
~/.config/labwc/battery-indicator.conf
~/.local/state/labwc-q4os/session-ready
~/.local/state/labwc-q4os/backups/<data-ora>/
```

Sistema (con `sudo`):

```text
/usr/share/wayland-sessions/labwc.desktop
/etc/default/zramswap                         # sempre, zram attivabile dal menu
/etc/sysctl.d/99-labwc-performance.conf       # solo se swappiness attivo
```

---

</details>

## Verifica e sviluppo

<details>
<summary>Comandi di verifica</summary>


Controlli statici e smoke test in una HOME temporanea (non toccano la tua
configurazione):

```bash
./scripts/validate.sh
```

Lo script verifica:

- `bash -n` su tutti gli script;
- compilazione Python (incluso `labwc-zram --status`);
- JSON di Waybar e wlogout;
- XML di labwc;
- permessi `+x`;
- rendering dei tre temi senza token `@@...@@` residui;
- generazione e validazione di `menu.xml`;
- `shellcheck` se installato.

---

</details>

## Troubleshooting

<details>
<summary>Guida al troubleshooting</summary>


**Prima di tutto: esegui la diagnostica**

```bash
labwc-doctor
labwc-doctor --fix
labwc-doctor --fix-system
```

Il doctor controlla configurazioni, permessi, sessione, barra, tema, menu,
zram, portali, XWayland e log, e ripara i file utente mancanti. Dal menu:
**TOOL reverseloop → Diagnostica e ripara desktop**.

**Il pulsante sessione di Waybar non faceva nulla**
Corretto: ora apre `labwc-power-menu` (Fuzzel/Zenity) con blocco, uscita,
sospensione, riavvio e spegnimento. Se un'azione di sistema viene negata,
controlla che `lxpolkit` sia attivo e che il servizio `polkit` sia in esecuzione.

**Non riesco ad aggiungere/rimuovere un'app dal menu**
Usa **App nel menu Labwc** col tasto destro sulla riga, oppure
**TOOL reverseloop → Gestisci app e preferite**. Fuzzel non ha un menu
contestuale per voce. Le preferite si rimuovono dalla stessa app, con il
**pulsante destro sulla riga** e “Rimuovi dai preferiti”.

**La sessione Labwc non compare nel display manager**
Verifica che esista `/usr/share/wayland-sessions/labwc.desktop`. Il display
manager deve supportare Wayland: su alcune installazioni Q4OS con **TDM**
le sessioni Wayland non vengono elencate. In quel caso si può avviare da TTY:

```bash
dbus-run-session labwc
```

oppure usare SDDM come display manager. Lo script non cambia il display
manager per non alterare la configurazione Q4OS esistente.

**Waybar non parte**
```bash
cat ~/.local/state/labwc-q4os/session.log
waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css
jq . ~/.config/waybar/config.jsonc
```

**Il menu non si aggiorna**
```bash
labwc --reconfigure
# oppure
labwc-reload
```

**Un'app non compare nel menu**
Controlla che il file `.desktop` abbia un `Exec` valido e che il programma sia
installato:

```bash
grep -E '^(Name|Exec|NoDisplay|Hidden)=' /usr/share/applications/nome.desktop
```

**Il tema non cambia dopo il login**
`~/.config/labwc/theme` deve contenere esattamente uno tra:
`nordic-cobalt`, `muted-crimson`, `sage-emerald`.

**Tornare a TDM dopo aver installato SDDM**
```bash
sudo systemctl disable sddm.service
sudo systemctl enable tdm.service
sudo ln -sf /usr/lib/systemd/system/tdm.service /etc/systemd/system/display-manager.service
printf '/usr/sbin/tdm\n' | sudo tee /etc/X11/default-display-manager
```
Il percorso di TDM può essere `/usr/sbin/tdm` o `/opt/trinity/bin/tdm`; verifica
con `command -v tdm` prima di sovrascrivere il file.

**Ripristinare le configurazioni precedenti**
Elenca i backup e scegli la generazione:

```bash
./install.sh --list-backups
./install.sh --restore 20261129-183007
```

I backup sono in `~/.local/state/labwc-q4os/backups/<data-ora>/`; l'installer
conserva gli ultimi tre completi.

**Disinstallare la sessione**
```bash
rm -rf ~/.config/labwc ~/.config/waybar ~/.config/fuzzel ~/.config/mako ~/.config/wlogout
rm -f ~/.local/bin/labwc-*                 # helper del progetto
rm -f ~/.local/share/applications/labwc-*.desktop
rm -rf ~/.local/share/labwc-q4os ~/.local/state/labwc-q4os
sudo rm -f /usr/share/wayland-sessions/labwc.desktop
```
Le impostazioni di Noctalia (`~/.config/noctalia`) e i pacchetti di sistema
restano: rimuovili separatamente solo se non ti servono.
Rimuovi zram/sysctl solo se non ti servono:
```bash
sudo rm -f /etc/sysctl.d/99-labwc-performance.conf
sudo systemctl disable --now zramswap.service
```

</details>

---

## Sicurezza e comportamento

- Lo script **non** viene eseguito come root; usa `sudo` solo per `apt`,
  `/usr/share/wayland-sessions` e i file in `/etc`.
- Non modifica il display manager, la sessione predefinita o i driver. Il menu
  GRUB viene toccato solo se rispondi sì alla domanda sul timeout di 1 secondo
  (default no), con backup di `/etc/default/grub`.
- Le configurazioni esistenti vengono salvate prima di essere sostituite.
- `apt-get` usa `--no-install-recommends` e opzioni non interattive.
- Nessun dato viene inviato all'esterno: sfondi e menu sono generati in locale.
- Le app nel menu vengono filtrate in base a `NoDisplay`, `Hidden`, `TryExec`,
  esistenza dell'eseguibile e duplicati (stesso programma).

<details>
<summary>Verifica di integrità e comandi</summary>

### Verifica di integrità del codice

Il bootstrap **verifica l'integrità** dei file rispetto a `SHA256SUMS` e a
un'ancora fissata in `bootstrap.sh`:

1. clona `main` in una **directory temporanea privata** (non riusa cache
   scrivibili e non cancella directory esistenti);
2. controlla che `origin` sia esattamente
   `https://github.com/reverseloop-dev/labwc-q4os`;
3. confronta l'hash di `SHA256SUMS` con `MANIFEST_SHA256` in `bootstrap.sh`;
4. esegue `sha256sum -c --strict SHA256SUMS` su tutti i file del progetto.

Se un file è stato modificato o il repository è un fork, l'installazione si
ferma. Per un fork consapevole: `LABWC_Q4OS_ALLOW_UNVERIFIED=1` (solo per
`install.sh`; il bootstrap verifica comunque il manifest).

Questa è **integrità, non autenticità**: `bootstrap.sh`, l'ancora e il manifest
arrivano tutti da `main`. Se un attaccante compromette l'intero repository e
il bootstrap servito, può riscrivere tutti e tre. Per questo il bootstrap va
scaricato da una release ufficiale e confrontato con l'hash pubblicato, non
eseguito alla cieca da `main`.

Verifica manuale consigliata, prima di eseguire il one-liner:

```bash
# scarica bootstrap e manifest, controlla l'hash del bootstrap
# (confrontalo con quello pubblicato nella release / nel commit ufficiale)
curl -fsSLO https://raw.githubusercontent.com/reverseloop-dev/labwc-q4os/main/bootstrap.sh
sha256sum bootstrap.sh

# ispeziona il codice e poi esegui
less bootstrap.sh
bash bootstrap.sh
```

Per controllare un clone manuale:

```bash
git remote -v          # deve essere reverseloop-dev/labwc-q4os
sha256sum -c --quiet SHA256SUMS
```

Firme GPG/minisign delle release sono il passo successivo consigliato per
un'autenticità vera.

---

</details>

## Da MentisOS a labwc-q4os

labwc-q4os nasce dalle ceneri di **MentisOS**, un mio progetto precedente
oggi abbandonato.

MentisOS non era solo una distribuzione leggera e veloce. Era anche un
contenitore di applicazioni che avevo creato: alcune funzionavano in locale,
altre usavano API di intelligenza artificiale. Per portarlo avanti servivano
una ISO dedicata, repository separati per ogni applicazione e repository di
sistema da mantenere nel tempo. Era una strada ambiziosa, ma il lavoro di
packaging e infrastruttura era troppo grande per il tempo disponibile.

Questo script riparte da una base solida, **Debian/Q4OS**, e aggiunge un
desktop labwc leggero, curato e già configurato. Non costruisce una nuova
distribuzione: la rende utilizzabile subito. Un passo alla volta, tutto quello
che era in MentisOS — app locali e app con API IA — troverà qui la sua casa.

Per ora l'obiettivo è **l'interfaccia grafica e le prestazioni**. Le web app
locali, come quelle di [TuxLab](https://tuxlab.site), devono girare fluide su
**PC molto vecchi**, senza rinunciare a grafica, semplicità e funzioni di base.

Voglio un desktop **accessibile a tutti**. Un esempio concreto: su Vinted un netbook
Toshiba o Acer di 10-15 anni o più si trova usato per 15 o 20 euro. Con
labwc-q4os può tornare utile per navigare, scrivere e usare le web app. Il
resto — nuove app e nuove funzioni — arriverà un passo alla volta.

E, detto tra noi: **salviamo Chromebook e vecchi netbook da morte certa**.

## Sviluppi futuri

Il viaggio è ancora lungo, ma il prossimo passo è già chiaro. Più avanti
voglio approfondire **Cage** (il compositore Wayland in modalità kiosk:
https://github.com/cage-kiosk/cage) per ampliare il progetto e renderlo ancora
più completo.

L’obiettivo è una modalità di avvio **ultra-leggera**, basata solo su un
**menu testuale** (una schermata a caratteri, senza desktop grafico) da cui
lanciare le applicazioni direttamente in modalità Cage kiosk. Così restano
attivi solo il compositore e l’app, con il minimo consumo di risorse e
batteria. È pensata soprattutto per macchine con **1 GB di RAM**, sempre su
base Debian.

Il piano prevede:

- **Utility per il menu shell**: una piccola applicazione dedicata per
  aggiungere, modificare e organizzare le voci del menu senza dover toccare
  a mano i file di configurazione.
- **App principali ottimizzate**: partire da quelle che uso e provo di più in
  questa modalità — **Chromium**, **Firefox ESR** e **FreeTube** — con gli
  accorgimenti necessari per il kiosk.
- **Uscita dall’app**: Cage avvia la finestra a schermo intero, senza
  decorazioni e senza pulsanti di chiusura. Serve quindi una **X** oppure un
  pulsante/scorciatoia dedicata per chiudere l’app e tornare al menu.

In contesti come un viaggio in treno, l’utilizzo è in genere legato a
un’unica attività per volta: lettura tramite lettore PDF, riproduzione video
su YouTube o navigazione web con Chromium o Firefox ESR. Limitare l’ambiente a
una singola applicazione attiva aiuta a mantenere il sistema snello,
riducendo i consumi e semplificando l’uso in movimento.

🔋 ***Autonomia ed esperimenti futuri***

L'accoppiata **labwc + cage** abbatte i consumi in background, migliorando drasticamente l'autonomia della batteria sui vecchi laptop.

Esperimento futuro (solo per nerd) e a tempo perso: creare una sessione **ultra-minimale** con solo cage e un menu testuale in shell, azzerando il superfluo **per spingere al massimo** l'efficienza energetica e il risparmio di RAM. Con questa modalità, neanche i vecchi netbook **da 1 GB di RAM** avranno il permesso di andare in pensione. 😊

## Test e ringraziamenti

I test sono stati fatti sia su una **macchina virtuale** sia su un **PC reale**. 
Per avere un quadro completo e provare anche il **touchscreen**  ho acquistato un **Lenovo Chromebook E300** 
rigorosamente usato e dal valore di 15 euro.

Il **firmware** (il programma di base che avvia il computer) del Chromebook è
stato modificato grazie a **MrChromebox**: https://docs.mrchromebox.tech/

**Attenzione prima di comprare un Chromebook.** Su un Chromebook la modifica
del firmware è **necessaria per installare Linux**. Prima di acquistarlo,
controlla che il modello sia compatibile sul sito di MrChromebox:
https://docs.mrchromebox.tech/ — Se invece compri un normale **notebook** o un **netbook**
(un piccolo portatile), non serve nessuna modifica al firmware.

L’idea di usare **labwc** (il desktop leggero di questo progetto) viene dai
consigli di **Riccardo Palombo**: https://www.youtube.com/@RiccardoPalombo

---

## Numeri del progetto

Tutti i numeri vengono dal [`CHANGELOG.md`](CHANGELOG.md): ogni voce è un
intervento registrato in una release. Le aree sono una stima per parole chiave
(una voce può riguardare più aspetti; qui conta la categoria con più parole
chiave, quindi ogni voce è contata una sola volta).

### Scheda numeri

| Indicatore | Valore |
| --- | ---: |
| Sezioni di release nel CHANGELOG (dalla 1.0 alla 1.28.12) | **74** |
| Voci/interventi totali nel CHANGELOG | **232** |
| Bug corretti | **10** |
| Nuove funzioni | **24** |
| Migliorie e ottimizzazioni | **8** |
| Interventi su temi e interfaccia | **53** |
| Interventi su installer e compatibilità | **101** |
| Interventi su documentazione | **9** |
| Altro / note tecniche e manutenzione | **27** |
| Script nel repository | **59** |
| File nel repository (esclusi gli artefatti di sviluppo) | **149** |
| Righe di script (Bash e Python) | **18.146** |
| Temi inclusi | **3** |

### Cosa è cambiato nel tempo

- **1.0 → 1.8**: nasce il desktop Labwc con temi, Waybar, Fuzzel, Mako,
  wlogout, menu e prime correzioni.
- **1.9 → 1.13**: installer, aggiornamenti, login SDDM e configurazione
  automatica.
- **1.14 → 1.19**: integrazione YouTube (360p), browser, wizard GTK e
  gtk-pipe-viewer.
- **1.20 → 1.22**: **Cage** per le app a schermo intero, FreeTube, Firefox ESR,
  touchscreen, ZRAM rifinita, chiusura di FreeTube resa affidabile e uscita
  definitiva da Cage con `exit`.
- **1.23 → 1.27**: scala dello schermo in Rust, batteria in Cage con **Ctrl+.**,
  **HUD** e **labwc-bluetooth**, menu senza duplicati con le app utente in
  TOOL reverseloop, **logo tono su tono** nel login come pattern, **backup
  unico con rollback**, workflow **Spec Kit** e README con sezioni tecniche a
  tendina.

---

## Lingua e traduzioni

Questo è un **progetto italiano**: l’italiano è la lingua predefinita e le
scelte predefinite di installazione restano in italiano.

È stata comunque aggiunta una **traduzione inglese** di:

- **app** e strumenti grafici del progetto (wizard, Preferenze e interfacce
  GTK), quando il PC usa una lingua inglese (`LANG`/`LC_ALL` che inizia con
  `en`);
- **script** e domande dell’installer;
- **documentazione**: questa pagina ha una versione inglese in
  [`README.en.md`](README.en.md).

La lingua si può forzare con `LABWC_Q4OS_LANG=it` oppure `LABWC_Q4OS_LANG=en`.
Senza variabili, il default resta **italiano**.

🇬🇧 [Read this README in English](README.en.md)

---

## Licenza

MIT — vedi [LICENSE](LICENSE).

Progetto e design: **reverseloop-dev**.
Segnalazioni e pull request: https://github.com/reverseloop-dev/labwc-q4os

🇮🇹 **Italiano** · 🇬🇧 [Read this README in English](README.en.md)
