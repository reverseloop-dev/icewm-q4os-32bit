<div align="center">

# 🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛🟨⬛

# ⚠️ IN FASE DI TEST — TEST TEST TEST ⚠️

### Progetto sperimentale. Non usarlo come desktop di produzione.

</div>

# trinity-q4os 32-bit

Ottimizzazione **estrema** della sessione **Trinity/Q4OS 32-bit** per PC con
**254 MB di RAM**, come il Compaq Presario 700.

Lo script **non installa un desktop** e **non usa IceWM**: modifica solo la
sessione Trinity già presente. Installa browser leggeri, migliora zram e
swappiness, riduce i processi TDE e aggiunge XPq4 e LookSwitcher.

🇮🇹 **Italiano** · 🇬🇧 [English README](README.en.md)

## Cosa fa

- **Falkon** e **NetSurf**; opzionale **Firefox ESR** con:
  - **uBlock Origin**, **Privacy Badger**, **enhanced-h264ify**;
  - estensione **YouTube 360p** per ridurre CPU e RAM.
- **Falkon AdBlock** con EasyList, EasyPrivacy e liste uBlock Origin.
- **zram lz4** al 50%, priorità 100; `vm.swappiness=100`,
  `vm.vfs_cache_pressure=50`.
- **Trinity estrema**:
  - compositing ed effetti di Twin disattivati;
  - desktop senza icone e senza ripristino sessione;
  - trim di klipper, kaccess, kmix, artsd, kdeconnect, welcome-screen;
  - pannello kicker e sfondo garantiti da un hook in `starttde`;
  - UI di rete disattivata di default (`nmcli`/`nmtui`).
- **XPq4** (tema Windows XP per Trinity) e **LookSwitcher**.
- Login predefinito **Trinity**.
- Backup delle configurazioni in `~/.local/state/trinity-q4os/backups/`.

## Installazione sicura

One-liner con verifica **SHA256SUMS** e ancora di fiducia, come lo script
originale:

```sh
curl -fsSL https://raw.githubusercontent.com/reverseloop-dev/icewm-q4os-32bit/main/bootstrap.sh | bash
```

Il bootstrap controlla repository, `SHA256SUMS` e ancora, poi avvia
`install.sh`. Per vedere prima il piano:

```sh
curl -fsSL https://raw.githubusercontent.com/reverseloop-dev/icewm-q4os-32bit/main/bootstrap.sh | bash -s -- --plan
```

Manuale:

```sh
git clone https://github.com/reverseloop-dev/icewm-q4os-32bit.git
cd icewm-q4os-32bit
./install.sh --plan          # piano, non modifica nulla
./install.sh --yes           # Falkon + NetSurf + add-on + XPq4 + LookSwitcher
```

Esempi:

```sh
./install.sh --browser both --no-addons --no-xpq4 --no-lookswitcher --yes
./install.sh --browser falkon --keep-network-ui --yes
./install.sh --no-zram --swappiness 60 --yes
```

Dopo l'installazione fai **logout e login**: le impostazioni TDE si applicano
all'avvio della sessione.

## Sotto 1 GB di RAM

Con **meno di 1 GB di RAM** usare sempre questo profilo, pensato per 254 MB.
Sopra 1 GB lo script è sicuro ma conservativo.

## Add-on: limite reale

- **Firefox ESR** supporta uBlock Origin, Privacy Badger e enhanced-h264ify.
- **Falkon** non accetta estensioni Chrome/AMO: usa il suo AdBlock con le
  liste equivalenti (EasyPrivacy + filtri uBlock).
- **NetSurf** non supporta estensioni.

Per “aprire tutto” con meno blocchi usa Firefox ESR; per la massima leggerezza
usa Falkon o NetSurf.

## Requisiti

- Q4OS/Trinity 32-bit o Debian i386 con Trinity installato.
- Utente normale con `sudo`.
- `curl` e `git` per il bootstrap one-liner
  (`sudo apt install curl git`).
- Connessione Internet per APT e per XPq4/add-on.

## Piano tecnico

- [`docs/PLAN-TRINITY-254MB.md`](docs/PLAN-TRINITY-254MB.md)

## Crediti

Progetto originale: [reverseloop-dev/labwc-q4os](https://github.com/reverseloop-dev/labwc-q4os).
XPq4: https://xpq4.sourceforge.io/ · LookSwitcher: repository Q4OS.

Licenza progetto: MIT — vedi [LICENSE](LICENSE).
