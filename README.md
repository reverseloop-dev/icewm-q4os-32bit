<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# ⚠️ IN FASE DI TEST — TEST TEST TEST ⚠️

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

### Progetto sperimentale. Non usarlo come desktop di produzione.

</div>

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# icewm-q4os 32-bit

Desktop **IceWM X11** leggero per **Q4OS basic / Debian 32-bit (i386)**,
derivato da `labwc-q4os`. Niente Wayland, niente compositor pesante:
pensato per PC con **254 MB di RAM** come il Compaq Presario 700.

🇮🇹 **Italiano** · 🇬🇧 [English README](README.en.md)

[![TEST](https://img.shields.io/badge/STATO-IN%20FASE%20DI%20TEST-facc15?style=for-the-badge&labelColor=111111)](https://github.com/reverseloop-dev/icewm-q4os-32bit)
[![Q4OS](https://img.shields.io/badge/Q4OS-basic%20i386-1e293b?style=flat-square)](https://q4os.org)
[![IceWM](https://img.shields.io/badge/IceWM-X11-3b82f6?style=flat-square)](https://ice-wm.org)
[![Nitrogen](https://img.shields.io/badge/Theme-Nitrogen%201.8-8b5cf6?style=flat-square)](https://www.opendesktop.org/s/Window-Managers/p/1018258)

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## 🟨⬛ TEST TEST TEST 🟨⬛

**README provvisorio.** Progetto in fase di test: istruzioni, nomi e
comportamenti possono cambiare senza preavviso.

<div align="center">

### 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Macchina di test dichiarata

- **Compaq Presario 700**
- **254 MB di RAM**
- CPU **32-bit**
- Avvio USB tramite **Plop Boot Manager**
- Q4OS basic 32-bit

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## ⚠️ Avviso RAM: 254 MB sono pochissimi

IceWM è molto più leggero di labwc, ma **Xorg, Q4OS e un browser moderno**
possono comunque esaurire 254 MB. Considera questa una prova di laboratorio.

Consigli:

- usare `--minimal` (automatico sotto 500 MB);
- attivare **zram**;
- **non** installare browser, FreeTube o Noctalia;
- usare `xterm`;
- chiudere le app prima di aprirne altre;
- aspettarti swap, lentezza e possibile OOM.

Comando consigliato:

```sh
./install.sh --minimal --browser none --no-freetube --yes
```

Override del profilo automatico:

```sh
ICEWM_Q4OS_FORCE_FULL=1 ./install.sh
```

<div align="center">

### 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Tema Nitrogen

Tema IceWM obbligatorio: **Nitrogen 1.8** di **jcsl e Marcus Moeller**,
ispirato a KDE Oxygen.

- Pagina: https://www.opendesktop.org/s/Window-Managers/p/1018258
- Licenza: **GPL-2**, file `COPYING` incluso nel tema.
- Gli XPM originali non vengono modificati.
- Sfondi e icone seguono le tre palette del progetto:
  Nordic Cobalt (blu), Muted Crimson (rosso tenue), Sage Emerald (verde salvia).

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Cosa contiene

- **IceWM** con taskbar nativa, menu, workspace e scorciatoie.
- **Tema Nitrogen** e tre palette/sfondi.
- **Icone applicazioni** generate dal progetto.
- **Menu dinamico** con categorie, preferiti e TOOL reverseloop.
- **dmenu** come launcher (al posto di Fuzzel, Wayland-only).
- **feh** per lo sfondo, **dunst** opzionale per le notifiche.
- **scrot** per screenshot, **slock** per bloccare lo schermo.
- **Menu sessione** con logout, sospensione, riavvio, spegnimento.
- **Audio** con ALSA/PulseAudio e tasti volume.
- **Bluetooth** con stato salvato.
- **Touchscreen** con xinput (dove disponibile).
- **zram** e swappiness con pannello grafico.
- **Backup e ripristino** delle configurazioni.
- **IceWM Doctor** per diagnostica e riparazione.
- **App manager**, preferenze, info di sistema, cambio tema.
- **Trinity/Plasma, LookSwitcher e XPq4** restano opzioni Q4OS se presenti.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Cosa è stato rimosso e perché

- **Cage e HUD Cage**: su X11 e 254 MB non portano benefici; erano un
  compositor Wayland kiosk. Rimossi con FreeTube-Cage.
- **Noctalia**: non supporta i386 ed è troppo pesante.
- **FreeTube**: nessun pacchetto ufficiale i386.
- **Waybar, Fuzzel, Mako, swaybg, wlogout, grim/slurp, swaylock**:
  sostituiti da componenti X11 leggeri.
- **labwc-screen-scaler (Rust)**: rimosso; su X11 si usa `xrandr`.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Requisiti

- **Q4OS basic 32-bit** o Debian i386.
- `icewm` nei repository; l'installer verifica i comandi essenziali.
- CPU x86 32-bit; **254 MB RAM** solo test.
- Xorg funzionante.
- Connessione Internet per APT.
- Utente normale con `sudo`.

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Avvio da USB su Compaq Presario 700 (Plop)

Il BIOS del Presario 700 non avvia da USB. Usa **Plop Boot Manager**:
parte da CD/floppy e passa alla chiavetta.

- Download ufficiale: https://www.plop.at/en/bootmanager/download.html
- Manuale: https://www.plop.at/en/bootmanager/full.html
- Versione: **Plop Boot Manager 5.0.15** (`plpbt-5.0.15.zip`).

1. masterizza `plpbt.iso` su CD;
2. avvia il Presario dal CD;
3. scegli **USB**;
4. avvia Q4OS 32-bit dalla chiavetta.

> Plop **non ha un repository GitHub ufficiale**: solo plop.at.
> Non usare fork o pacchetti di terze parti non verificati.

<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Installazione (TEST)

One-liner:

```sh
curl -fsSL https://raw.githubusercontent.com/reverseloop-dev/icewm-q4os-32bit/main/bootstrap.sh | bash
```

Manuale:

```sh
git clone https://github.com/reverseloop-dev/icewm-q4os-32bit.git
cd icewm-q4os-32bit
./install.sh --plan        # piano pacchetti, non installa
./install.sh               # installazione interattiva
```

Esempi:

```sh
./install.sh --theme blue --minimal --browser none --no-freetube --yes
./install.sh --theme red --no-zram --yes
./install.sh --help
```

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

## Sessione e login

IceWM è una sessione **X11**. L'installer registra:

`/usr/share/xsessions/icewm-q4os.desktop`

Al login Q4OS/TDM scegli **IceWM**. Se non compare:

```sh
startx /usr/local/libexec/icewm-q4os/icewm-session
```

Logout: menu sessione o `Super+Shift+Q`.

<div align="center">

### 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Dopo l'installazione

- `Super+D`: dmenu
- `Super+Invio`: xterm
- `Super+L`: slock
- `Print`: screenshot intero
- `Shift+Print`: screenshot area
- `Super+Shift+R`: ricarica menu/desktop
- `Super+Shift+T`: cambia tema
- `Super+Shift+H`: aiuto
- `Super+Shift+Q`: menu sessione

Backup: `~/.local/share/icewm-q4os/backups/`.
Ripristino: `./install.sh --restore` oppure `--list-backups`.
Log: `~/.local/state/icewm-q4os/session.log`.

## Limiti noti (TEST)

| Funzione | Stato i386 |
|---|---|
| IceWM + Nitrogen | Da verificare su Q4OS reale |
| Menu, preferiti, app manager | Inclusi |
| Screenshot, lock, sessione | scrot/slock, da testare |
| Audio | ALSA/PulseAudio, dipende dall'hardware |
| Bluetooth | Da testare con dongle |
| Touchscreen | xinput, device-specific |
| Browser | Sconsigliato su 254 MB; default Nessuno |
| Cage/HUD/FreeTube/Noctalia | Rimossi |
| SDDM/TDM temi login | Non gestiti: TDM resta Q4OS |

<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# TEST TEST TEST — NON PRODUZIONE

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

</div>

## Crediti

Progetto originale: [reverseloop-dev/labwc-q4os](https://github.com/reverseloop-dev/labwc-q4os).
Port IceWM: [reverseloop-dev/icewm-q4os-32bit](https://github.com/reverseloop-dev/icewm-q4os-32bit).
Tema Nitrogen: jcsl e Marcus Moeller, GPL-2.

Licenza progetto: MIT — vedi [LICENSE](LICENSE).

> 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛
