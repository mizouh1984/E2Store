# mizou1984 E2 Store (v7.3.0)

Official Repository: https://github.com/mizouh1984/E2Store

## Quick Install Command (Telnet / SSH)
```sh
wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/E2Store/main/installer.sh -O - | /bin/sh
```

## Included Files
- `installer.sh` — Complete native Enigma2 installer
- `catalog.json` — Live plugin & image catalog
- `compatibility.json` — Device compatibility database
- `version.txt` — Store release version & notes
- `plugin.py` / `cloud_restore.py` / `__init__.py` / `plugin.png` / `auto_updater.sh` — Enigma2 plugin files
- `.github/workflows/release.yml` — Automated `.ipk` release builder (copies `cloud_restore.py`)
- `enigma2-plugin-extensions-mizou1984store_7.3.0_all.ipk` & `enigma2-plugin-extensions-mizou1984store_7.3.0_all.deb` — Ready OE2.0/OE-A & DreamOS packages
