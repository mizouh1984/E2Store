#!/bin/sh
# ==============================================================================
# mizou1984 Exclusive E2 Store — Autonomous Background Auto-Updater (v7.3.0)
# Silent Store Self-Update + Direct Official Developer Plugin Updates
# ==============================================================================

STATE_DIR="/etc/mizou1984_store"
INSTALLED_FILE="$STATE_DIR/installed.list"
SHA_DB="$STATE_DIR/upstream_sha.db"
STORE_VER_FILE="$STATE_DIR/store_version.txt"
LOG_FILE="/tmp/mizou1984_autoupdate.log"

mkdir -p "$STATE_DIR"
touch "$INSTALLED_FILE" "$SHA_DB"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] [mizou1984] $1" | tee -a "$LOG_FILE"
}

if [ -f /var/lib/dpkg/status ]; then
  PKG_MGR="dpkg"
else
  PKG_MGR="opkg"
fi

# Silent background Store self-update (no account info shown on TV)
CB_TS=$(date +%s 2>/dev/null || echo 1)
LOCAL_STORE_VER=$(cat "$STORE_VER_FILE" 2>/dev/null | tr -d '\r\n ')
REMOTE_STORE_VER=$(wget -q --no-check-certificate -O - "https://raw.githubusercontent.com/mizouh1984/E2Store/main/version.txt?t=$CB_TS" 2>/dev/null | tr -d '\r\n ')
if [ -z "$REMOTE_STORE_VER" ] && command -v curl >/dev/null 2>&1; then
  REMOTE_STORE_VER=$(curl -fsSLk "https://raw.githubusercontent.com/mizouh1984/E2Store/main/version.txt?t=$CB_TS" 2>/dev/null | tr -d '\r\n ')
fi

IS_REMOTE_NEWER=0
if [ -n "$REMOTE_STORE_VER" ] && [ "$REMOTE_STORE_VER" != "$LOCAL_STORE_VER" ]; then
  if command -v python3 >/dev/null 2>&1; then
    IS_REMOTE_NEWER=$(python3 -c 'import sys,re; p=lambda s: tuple([int(x) for x in re.findall("[0-9]+",s)]+[0,0,0])[:4]; print(1 if p(sys.argv[1])>p(sys.argv[2]) else 0)' "$REMOTE_STORE_VER" "$LOCAL_STORE_VER" 2>/dev/null || echo 0)
  elif command -v python >/dev/null 2>&1; then
    IS_REMOTE_NEWER=$(python -c 'import sys,re; p=lambda s: tuple([int(x) for x in re.findall("[0-9]+",s)]+[0,0,0])[:4]; print(1 if p(sys.argv[1])>p(sys.argv[2]) else 0)' "$REMOTE_STORE_VER" "$LOCAL_STORE_VER" 2>/dev/null || echo 0)
  fi
fi

if [ "$IS_REMOTE_NEWER" = "1" ]; then
  log "New mizou1984 Store update available ($LOCAL_STORE_VER -> $REMOTE_STORE_VER). Updating silently..."
  rm -f /tmp/mizou1984_selfupdate.sh /tmp/mizou1984_selfupdate.clean
  if command -v curl >/dev/null 2>&1; then
    curl -fsSLk -H "Cache-Control: no-cache" "https://raw.githubusercontent.com/mizouh1984/E2Store/main/installer.sh?t=$CB_TS" -o /tmp/mizou1984_selfupdate.sh 2>/dev/null
  fi
  if [ ! -s /tmp/mizou1984_selfupdate.sh ]; then
    wget -q --no-check-certificate "https://raw.githubusercontent.com/mizouh1984/E2Store/main/installer.sh?t=$CB_TS" -O /tmp/mizou1984_selfupdate.sh 2>/dev/null
  fi
  if [ -s /tmp/mizou1984_selfupdate.sh ]; then
    tr -d '\015' < /tmp/mizou1984_selfupdate.sh > /tmp/mizou1984_selfupdate.clean 2>/dev/null && mv -f /tmp/mizou1984_selfupdate.clean /tmp/mizou1984_selfupdate.sh
    DL_VER=$(awk -F'"' '/^PLUGIN_VERSION = /{print $2; exit}' /tmp/mizou1984_selfupdate.sh 2>/dev/null)
    if [ -n "$DL_VER" ] && [ "$DL_VER" = "$REMOTE_STORE_VER" ] && grep -q 'EOF_MIZOU1984_UPDATER' /tmp/mizou1984_selfupdate.sh 2>/dev/null; then
      chmod +x /tmp/mizou1984_selfupdate.sh
      /bin/sh /tmp/mizou1984_selfupdate.sh --no-restart >> "$LOG_FILE" 2>&1
      rm -f /tmp/mizou1984_selfupdate.sh
      log "mizou1984 Store updated silently to v$REMOTE_STORE_VER."
    else
      log "installer.sh version ($DL_VER) != version.txt ($REMOTE_STORE_VER); trying direct plugin.py fallback..."
      rm -f /tmp/mizou1984_plugin_new.py /tmp/mizou1984_plugin_new.clean
      (curl -fsSLk -H "Cache-Control: no-cache" "https://raw.githubusercontent.com/mizouh1984/E2Store/main/plugin.py?t=$CB_TS" -o /tmp/mizou1984_plugin_new.py 2>/dev/null || wget -q --no-check-certificate "https://raw.githubusercontent.com/mizouh1984/E2Store/main/plugin.py?t=$CB_TS" -O /tmp/mizou1984_plugin_new.py 2>/dev/null)
      if [ -s /tmp/mizou1984_plugin_new.py ] && grep -q 'Mizou1984StoreScreen' /tmp/mizou1984_plugin_new.py 2>/dev/null && grep -q 'def Plugins' /tmp/mizou1984_plugin_new.py 2>/dev/null; then
        tr -d '\015' < /tmp/mizou1984_plugin_new.py > /tmp/mizou1984_plugin_new.clean
        PY_OK=0
        if command -v python3 >/dev/null 2>&1; then
          python3 -W error -m py_compile /tmp/mizou1984_plugin_new.clean >/dev/null 2>&1 && PY_OK=1
        elif command -v python >/dev/null 2>&1; then
          python -m py_compile /tmp/mizou1984_plugin_new.clean >/dev/null 2>&1 && PY_OK=1
        else
          PY_OK=1
        fi
        if [ "$PY_OK" -eq 1 ]; then
          mv -f /tmp/mizou1984_plugin_new.clean /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.py
          chmod 644 /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.py
          rm -rf /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/__pycache__ /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/*.pyc /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/*.pyo
          if [ -d "/usr/lib64/enigma2/python/Plugins/Extensions/Mizou1984Store" ] && [ ! -L "/usr/lib64" ]; then
            rm -rf /usr/lib64/enigma2/python/Plugins/Extensions/Mizou1984Store 2>/dev/null || true
          fi
          echo "$REMOTE_STORE_VER" > "$STORE_VER_FILE"
          log "Updated & verified plugin.py directly to v$REMOTE_STORE_VER."
        else
          log "Direct plugin.py failed py_compile safety check — keeping current plugin.py intact."
        fi
      fi
      rm -f /tmp/mizou1984_selfupdate.sh /tmp/mizou1984_plugin_new.py /tmp/mizou1984_plugin_new.clean /tmp/mizou1984_plugin_new.clean.pyc 2>/dev/null || true
    fi
  fi
fi

log "Checking official developer sources for installed plugins (mode: $PKG_MGR)..."

UPDATED_ANY=0

while IFS= read -r PLUGIN_ID || [ -n "$PLUGIN_ID" ]; do
  [ -z "$PLUGIN_ID" ] && continue

  API_URL=""
  CMD_OPKG=""
  CMD_DPKG=""
  PLUGIN_NAME="$PLUGIN_ID"

  case "$PLUGIN_ID" in
    "ajpanel")
      API_URL="https://api.github.com/repos/AMAJamry/AJPanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="AJPanel"
      ;;
    "linuxsat-panel")
      API_URL="https://api.github.com/repos/OwnerPlugins/LinuxsatPanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OwnerPlugins/LinuxsatPanel/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OwnerPlugins/LinuxsatPanel/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Linuxsat-Panel"
      ;;
    "epanel-addon")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/epanel.tar.gz && if command -v python3 >/dev/null 2>&1; then URL="https://gitlab.com/eliesat/extensions/-/raw/main/epanel/epanel-py3-5.8-r2.tar.gz"; else URL="https://gitlab.com/eliesat/extensions/-/raw/main/epanel/epanel-py2-5.8-r2.tar.gz"; fi && (wget --no-check-certificate -q -O /tmp/epanel.tar.gz "$URL" || curl -fsSLk -o /tmp/epanel.tar.gz "$URL") && tar -xzf /tmp/epanel.tar.gz -C / && rm -f /tmp/epanel.tar.gz && echo "[mizou1984] ePanel 5.8-r2 installed!"'
      CMD_DPKG='rm -f /tmp/epanel.tar.gz && if command -v python3 >/dev/null 2>&1; then URL="https://gitlab.com/eliesat/extensions/-/raw/main/epanel/epanel-py3-5.8-r2.tar.gz"; else URL="https://gitlab.com/eliesat/extensions/-/raw/main/epanel/epanel-py2-5.8-r2.tar.gz"; fi && (wget --no-check-certificate -q -O /tmp/epanel.tar.gz "$URL" || curl -fsSLk -o /tmp/epanel.tar.gz "$URL") && tar -xzf /tmp/epanel.tar.gz -C / && rm -f /tmp/epanel.tar.gz && echo "[mizou1984] ePanel 5.8-r2 installed!"'
      PLUGIN_NAME="ePanel (Addons & SoftCam Manager)"
      ;;
    "levi45-panel")
      API_URL="https://api.github.com/repos/levi-45/Addon/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Levi45 Addons Panel"
      ;;
    "ciefp-panel")
      API_URL="https://api.github.com/repos/ciefp/CiefpPlugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp Panel (CIFP)"
      ;;
    "aio-panel")
      API_URL="https://api.github.com/repos/OliOli2013/PanelAIO-Plugin/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/panelaio.ipk && (wget --no-check-certificate -q -O /tmp/panelaio.ipk https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.4/enigma2-plugin-extensions-panelaio_18.2.4_all.ipk || curl -fsSLk -o /tmp/panelaio.ipk https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.4/enigma2-plugin-extensions-panelaio_18.2.4_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/panelaio.ipk && rm -f /tmp/panelaio.ipk'
      CMD_DPKG='rm -f /tmp/panelaio.deb && (wget --no-check-certificate -q -O /tmp/panelaio.deb https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.4/enigma2-plugin-extensions-panelaio_18.2.4_all.deb || curl -fsSLk -o /tmp/panelaio.deb https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.4/enigma2-plugin-extensions-panelaio_18.2.4_all.deb) && dpkg -i --force-overwrite /tmp/panelaio.deb && apt-get -f install -y && rm -f /tmp/panelaio.deb'
      PLUGIN_NAME="AIO Panel v18.2.4 (All-In-One)"
      ;;
    "enigma-play")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="EnigmaPlay"
      ;;
    "tunisiasat-panel")
      API_URL=""
      CMD_OPKG='rm -f /tmp/tspanel.ipk && (wget --no-check-certificate -q -O /tmp/tspanel.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-tspanel_8.1_all.ipk || curl -fsSLk -o /tmp/tspanel.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-tspanel_8.1_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/tspanel.ipk && rm -f /tmp/tspanel.ipk'
      CMD_DPKG='rm -rf /tmp/tspanel_deb && mkdir -p /tmp/tspanel_deb && (wget --no-check-certificate -q -O /tmp/tspanel_deb/ts.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-tspanel_8.1_all.ipk || curl -fsSLk -o /tmp/tspanel_deb/ts.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-tspanel_8.1_all.ipk) && (cd /tmp/tspanel_deb && ar -x ts.ipk && tar -xzf data.tar.gz -C /) && rm -rf /tmp/tspanel_deb && echo "[mizou1984] TSpanel v8.1 installed!"'
      PLUGIN_NAME="TunisiaSat Panel (TSpanel)"
      ;;
    "satvenus-panel")
      API_URL=""
      CMD_OPKG='rm -f /tmp/satvenus.tar.gz /tmp/satvenus.ipk && if (wget --no-check-certificate -q -O /tmp/satvenus.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel-7.3.3.tar.gz || curl -fsSLk -o /tmp/satvenus.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel-7.3.3.tar.gz) && [ -s /tmp/satvenus.tar.gz ]; then tar -xzf /tmp/satvenus.tar.gz -C /; else (wget --no-check-certificate -q -O /tmp/satvenus.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-satvenus-panel_7.3.2_all.ipk || curl -fsSLk -o /tmp/satvenus.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-satvenus-panel_7.3.2_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/satvenus.ipk; fi && rm -f /tmp/satvenus.tar.gz /tmp/satvenus.ipk && echo "[mizou1984] SatVenus Panel installed!"'
      CMD_DPKG='rm -rf /tmp/satvenus.tar.gz /tmp/sv_deb && if (wget --no-check-certificate -q -O /tmp/satvenus.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel-7.3.3.tar.gz || curl -fsSLk -o /tmp/satvenus.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel-7.3.3.tar.gz) && [ -s /tmp/satvenus.tar.gz ]; then tar -xzf /tmp/satvenus.tar.gz -C /; else mkdir -p /tmp/sv_deb && (wget --no-check-certificate -q -O /tmp/sv_deb/sv.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-satvenus-panel_7.3.2_all.ipk || curl -fsSLk -o /tmp/sv_deb/sv.ipk https://raw.githubusercontent.com/ostende/ostende-3rdparty-plugins/master/enigma2-plugin-extensions-satvenus-panel_7.3.2_all.ipk) && (cd /tmp/sv_deb && ar -x sv.ipk && tar -xzf data.tar.gz -C /); fi && rm -rf /tmp/satvenus.tar.gz /tmp/sv_deb && echo "[mizou1984] SatVenus Panel installed!"'
      PLUGIN_NAME="SatVenus Panel"
      ;;
    "eliesat-panel")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Feliesatpanel/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh -O - | /bin/sh'
      PLUGIN_NAME="ElieSat Panel"
      ;;
    "alayer-plugin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/alajre/alajre.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/alajre/alajre.sh -O - | /bin/sh'
      PLUGIN_NAME="Alayer (Alaire)"
      ;;
    "ansite-plugin")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ansite/ansite.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ansite/ansite.sh -O - | /bin/sh'
      PLUGIN_NAME="Ansite"
      ;;
    "athantimes")
      API_URL="https://api.github.com/repos/fairbird/AthanTimes/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/AthanTimes/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/AthanTimes/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="AthanTimes"
      ;;
    "bitrate-viewer")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-bitrate || opkg install enigma2-plugin-extensions-bitrateviewer'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-bitrateviewer'
      PLUGIN_NAME="BitrateViewer"
      ;;
    "bootlogo-swapper")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogoswapper/bootlogoswapper-eliesat-special-edition.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogoswapper/bootlogoswapper-eliesat-special-edition.sh -O - | /bin/sh'
      PLUGIN_NAME="BootLogoSwapper"
      ;;
    "epg-translator")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='opkg install enigma2-plugin-extensions-epgtranslator || opkg install enigma2-plugin-extensions-translator'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-epgtranslator'
      PLUGIN_NAME="EPGTranslator"
      ;;
    "ipaudio-plus")
      API_URL="https://api.github.com/repos/ziko-ZR1/IPAudio/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro (ElieSat Multi-Arch)"
      ;;
    "xtraevent")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-4.2.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-4.2.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v4.2 (Classic Py2/Py3)"
      ;;
    "quran-karim")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/quran-karim/quran-karim.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/quran-karim/quran-karim.sh -O - | /bin/sh'
      PLUGIN_NAME="Quran Karim (القرآن الكريم)"
      ;;
    "historyzap-selector")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-historyzapselector'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-historyzapselector'
      PLUGIN_NAME="HistoryZap Selector"
      ;;
    "dream-explorer")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-dreamexplorer'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-dreamexplorer'
      PLUGIN_NAME="DreamExplorer"
      ;;
    "permanent-clock")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-permanentclock'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-permanentclock'
      PLUGIN_NAME="PermanentClock"
      ;;
    "autobouquets-maker")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-systemplugins-autobouquetsmaker'
      CMD_DPKG='apt-get install -y enigma2-plugin-systemplugins-autobouquetsmaker'
      PLUGIN_NAME="AutoBouquetsMaker"
      ;;
    "tmdb-info")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-tmdb'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-tmdb'
      PLUGIN_NAME="TMDB Movie Info"
      ;;
    "fury-biss")
      API_URL="https://api.github.com/repos/islam-2412/FuryBiss/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/FuryBiss/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/FuryBiss/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="FuryBiss (Auto Feed BISS)"
      ;;
    "ai-fury")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="AIFury (AI EPG Translator & Tools)"
      ;;
    "fury-posterx")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="FuryPosterX"
      ;;
    "fury-setup-plugin")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Fury-FHD Setup & Control"
      ;;
    "oscam-emu-mohamed")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu Universal"
      ;;
    "ncam-emu-mohamed")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="NCam-Emu Universal"
      ;;
    "levi45-multicam")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="Levi45 Multicam Manager"
      ;;
    "keyadder")
      API_URL="https://api.github.com/repos/fairbird/KeyAdder/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="KeyAdder"
      ;;
    "oscam-icam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamall-kite888.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamall-kite888.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-ICam (Sky DE/IT/UK)"
      ;;
    "oscam-smod")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Smod Universal"
      ;;
    "oscam-samur")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/samur/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/samur/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam Samur Edition"
      ;;
    "ncam-icam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="NCam-ICam Universal"
      ;;
    "ncam-fairbird")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/raed/ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/raed/ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="NCam Fairbird (Raed Edition)"
      ;;
    "ncam-raed-162")
      API_URL="https://api.github.com/repos/fairbird/TSipanel-pyhon3/commits?per_page=1"
      CMD_OPKG='ARCH=$(uname -m); if echo "$ARCH" | grep -qiE "aarch64|arm64"; then F="Cams-arm64"; elif echo "$ARCH" | grep -qiE "mips"; then F="Cams-mips"; else F="Cams-arm"; fi; rm -f /tmp/ncam162.ipk && (wget --no-check-certificate -q -O /tmp/ncam162.ipk "https://raw.githubusercontent.com/fairbird/TSipanel-pyhon3/main/$F/enigma2-cams-ncam_16.2_all.ipk" || curl -fsSLk -o /tmp/ncam162.ipk "https://raw.githubusercontent.com/fairbird/TSipanel-pyhon3/main/$F/enigma2-cams-ncam_16.2_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/ncam162.ipk && rm -f /tmp/ncam162.ipk'
      CMD_DPKG='ARCH=$(uname -m); if echo "$ARCH" | grep -qiE "aarch64|arm64"; then F="Cams-arm64"; elif echo "$ARCH" | grep -qiE "mips"; then F="Cams-mips"; else F="Cams-arm"; fi; rm -rf /tmp/ncam162_d && mkdir -p /tmp/ncam162_d && (wget --no-check-certificate -q -O /tmp/ncam162_d/nc.ipk "https://raw.githubusercontent.com/fairbird/TSipanel-pyhon3/main/$F/enigma2-cams-ncam_16.2_all.ipk" || curl -fsSLk -o /tmp/ncam162_d/nc.ipk "https://raw.githubusercontent.com/fairbird/TSipanel-pyhon3/main/$F/enigma2-cams-ncam_16.2_all.ipk") && (cd /tmp/ncam162_d && ar -x nc.ipk && tar -xzf data.tar.gz -C /) && rm -rf /tmp/ncam162_d && echo "[mizou1984] NCam v16.2 installed!"'
      PLUGIN_NAME="NCam v16.2 Latest (Fairbird / RAED)"
      ;;
    "ncam-biko-158")
      API_URL="https://api.github.com/repos/biko-73/Ncam_EMU/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/ncam158.ipk && (wget --no-check-certificate -q -O /tmp/ncam158.ipk https://raw.githubusercontent.com/biko-73/Ncam_EMU/main/enigma2-plugin-softcams-ncam_V15.8-r0_all.ipk || curl -fsSLk -o /tmp/ncam158.ipk https://raw.githubusercontent.com/biko-73/Ncam_EMU/main/enigma2-plugin-softcams-ncam_V15.8-r0_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/ncam158.ipk && rm -f /tmp/ncam158.ipk'
      CMD_DPKG='rm -f /tmp/ncam158.deb && (wget --no-check-certificate -q -O /tmp/ncam158.deb https://raw.githubusercontent.com/biko-73/Ncam_EMU/main/enigma2-plugin-softcams-ncam-osdreambox_V15.8-r0.deb || curl -fsSLk -o /tmp/ncam158.deb https://raw.githubusercontent.com/biko-73/Ncam_EMU/main/enigma2-plugin-softcams-ncam-osdreambox_V15.8-r0.deb) && dpkg -i --force-overwrite /tmp/ncam158.deb && apt-get -f install -y && rm -f /tmp/ncam158.deb'
      PLUGIN_NAME="NCam-Emu V15.8-r0 (Biko-73 Universal)"
      ;;
    "gosat-gcam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/gosatplus.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/gosatplus.sh -O - | /bin/sh'
      PLUGIN_NAME="Gosat / GCam Universal (القوسات)"
      ;;
    "powercam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam.sh -O - | /bin/sh'
      PLUGIN_NAME="PowerCam Universal (MOHAMED_OS / ElieSat)"
      ;;
    "cccam-universal")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/cccam/cccam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/cccam/cccam.sh -O - | /bin/sh'
      PLUGIN_NAME="CCcam 2.3.9-r6 Official (ARM / AArch64 / MIPS)"
      ;;
    "cccam-232-levi45")
      API_URL=""
      CMD_OPKG='rm -f /tmp/cccam-levi45.ipk && (wget --no-check-certificate -q -O /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk || curl -fsSLk -o /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/cccam-levi45.ipk && rm -f /tmp/cccam-levi45.ipk'
      CMD_DPKG='rm -f /tmp/cccam-levi45.ipk && (wget --no-check-certificate -q -O /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk || curl -fsSLk -o /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk) && dpkg -i --force-overwrite /tmp/cccam-levi45.ipk 2>/dev/null || true; rm -f /tmp/cccam-levi45.ipk'
      PLUGIN_NAME="CCcam 2.3.2 Classic (Levi45 Edition)"
      ;;
    "cccam-raed-multi")
      API_URL=""
      CMD_OPKG='rm -rf /tmp/cccam_all.tar.gz /tmp/cccam_ext && (wget --no-check-certificate -q -O /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz || curl -fsSLk -o /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz) && tar -xzf /tmp/cccam_all.tar.gz -C / && rm -f /tmp/cccam_all.tar.gz && echo "[mizou1984] CCcam Multi-Image Pack installed!"'
      CMD_DPKG='rm -rf /tmp/cccam_all.tar.gz /tmp/cccam_ext && (wget --no-check-certificate -q -O /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz || curl -fsSLk -o /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz) && tar -xzf /tmp/cccam_all.tar.gz -C / && rm -f /tmp/cccam_all.tar.gz && echo "[mizou1984] CCcam Multi-Image Pack installed!"'
      PLUGIN_NAME="CCcam 2.3.9 Multi-Image Pack (RAED — OpenSPA / Merlin / GP / VTi / ATV)"
      ;;
    "oscam-levi-12073")
      API_URL="https://api.github.com/repos/levi-45/Multicam/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/oscam-12073.ipk && (wget --no-check-certificate -q -O /tmp/oscam-12073.ipk https://raw.githubusercontent.com/levi-45/Multicam/main/Cams_ipk/All/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_12073-803_all.ipk || curl -fsSLk -o /tmp/oscam-12073.ipk https://raw.githubusercontent.com/levi-45/Multicam/main/Cams_ipk/All/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_12073-803_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-12073.ipk && rm -f /tmp/oscam-12073.ipk'
      CMD_DPKG='rm -f /tmp/oscam-12073.deb && (wget --no-check-certificate -q -O /tmp/oscam-12073.deb https://raw.githubusercontent.com/levi-45/Multicam/main/Cams_deb/All/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_12073-803_all.deb || curl -fsSLk -o /tmp/oscam-12073.deb https://raw.githubusercontent.com/levi-45/Multicam/main/Cams_deb/All/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_12073-803_all.deb) && dpkg -i --force-overwrite /tmp/oscam-12073.deb && apt-get -f install -y && rm -f /tmp/oscam-12073.deb'
      PLUGIN_NAME="OSCam-Emu 12073-r803 Latest (Levi45 PCSC)"
      ;;
    "oscam-ham-11991")
      API_URL="https://api.github.com/repos/Ham-ahmed/2711/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/oscam-11991.ipk && (wget --no-check-certificate -q -O /tmp/oscam-11991.ipk https://raw.githubusercontent.com/Ham-ahmed/2711/main/enigma2-plugin-softcams-oscam_11991-emu-r802_all.ipk || curl -fsSLk -o /tmp/oscam-11991.ipk https://raw.githubusercontent.com/Ham-ahmed/2711/main/enigma2-plugin-softcams-oscam_11991-emu-r802_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-11991.ipk && rm -f /tmp/oscam-11991.ipk'
      CMD_DPKG='rm -rf /tmp/o11991 && mkdir -p /tmp/o11991 && (wget --no-check-certificate -q -O /tmp/o11991/o.ipk https://raw.githubusercontent.com/Ham-ahmed/2711/main/enigma2-plugin-softcams-oscam_11991-emu-r802_all.ipk || curl -fsSLk -o /tmp/o11991/o.ipk https://raw.githubusercontent.com/Ham-ahmed/2711/main/enigma2-plugin-softcams-oscam_11991-emu-r802_all.ipk) && (cd /tmp/o11991 && ar -x o.ipk && (tar -xzf data.tar.gz -C / 2>/dev/null || tar -xf data.tar.* -C /)) && rm -rf /tmp/o11991 && echo "[mizou1984] OSCam 11991-r802 installed!"'
      PLUGIN_NAME="OSCam-Emu 11991-r802 (Ham-ahmed)"
      ;;
    "oscam-ham-11975")
      API_URL="https://api.github.com/repos/Ham-ahmed/13N/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/oscam-11975.ipk && (wget --no-check-certificate -q -O /tmp/oscam-11975.ipk https://raw.githubusercontent.com/Ham-ahmed/13N/main/enigma2-plugin-softcams-oscam_11975-emu-r802_all.ipk || curl -fsSLk -o /tmp/oscam-11975.ipk https://raw.githubusercontent.com/Ham-ahmed/13N/main/enigma2-plugin-softcams-oscam_11975-emu-r802_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-11975.ipk && rm -f /tmp/oscam-11975.ipk'
      CMD_DPKG='rm -rf /tmp/o11975 && mkdir -p /tmp/o11975 && (wget --no-check-certificate -q -O /tmp/o11975/o.ipk https://raw.githubusercontent.com/Ham-ahmed/13N/main/enigma2-plugin-softcams-oscam_11975-emu-r802_all.ipk || curl -fsSLk -o /tmp/o11975/o.ipk https://raw.githubusercontent.com/Ham-ahmed/13N/main/enigma2-plugin-softcams-oscam_11975-emu-r802_all.ipk) && (cd /tmp/o11975 && ar -x o.ipk && (tar -xzf data.tar.gz -C / 2>/dev/null || tar -xf data.tar.* -C /)) && rm -rf /tmp/o11975 && echo "[mizou1984] OSCam 11975-r802 installed!"'
      PLUGIN_NAME="OSCam-Emu 11975-r802 (Ham-ahmed)"
      ;;
    "oscam-levi-11968")
      API_URL="https://api.github.com/repos/levi-45/Multicam/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/oscam-11968.ipk && (wget --no-check-certificate -q -O /tmp/oscam-11968.ipk https://raw.githubusercontent.com/Ham-ahmed/0610/main/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_11968-803_all.ipk || curl -fsSLk -o /tmp/oscam-11968.ipk https://raw.githubusercontent.com/Ham-ahmed/0610/main/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_11968-803_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-11968.ipk && rm -f /tmp/oscam-11968.ipk'
      CMD_DPKG='rm -rf /tmp/o11968 && mkdir -p /tmp/o11968 && (wget --no-check-certificate -q -O /tmp/o11968/o.ipk https://raw.githubusercontent.com/Ham-ahmed/0610/main/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_11968-803_all.ipk || curl -fsSLk -o /tmp/o11968/o.ipk https://raw.githubusercontent.com/Ham-ahmed/0610/main/enigma2-plugin-softcams-oscam-emu-pcsc-levi45_11968-803_all.ipk) && (cd /tmp/o11968 && ar -x o.ipk && (tar -xzf data.tar.gz -C / 2>/dev/null || tar -xf data.tar.* -C /)) && rm -rf /tmp/o11968 && echo "[mizou1984] OSCam 11968-r803 installed!"'
      PLUGIN_NAME="OSCam-Emu 11968-r803 (Levi45 PCSC)"
      ;;
    "oscam-levi-11950")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu 11950-r803 (Levi45 Universal)"
      ;;
    "oscam-levi-11887")
      API_URL=""
      CMD_OPKG='rm -f /tmp/oscam-11887.ipk && (wget --no-check-certificate -q -O /tmp/oscam-11887.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.ipk || curl -fsSLk -o /tmp/oscam-11887.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-11887.ipk && rm -f /tmp/oscam-11887.ipk'
      CMD_DPKG='rm -f /tmp/oscam-11887.deb && (wget --no-check-certificate -q -O /tmp/oscam-11887.deb https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.deb || curl -fsSLk -o /tmp/oscam-11887.deb https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.deb) && dpkg -i --force-overwrite /tmp/oscam-11887.deb && apt-get -f install -y && rm -f /tmp/oscam-11887.deb'
      PLUGIN_NAME="OSCam-Emu 11887-r803 (Levi45)"
      ;;
    "oscam-youchie-11886")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/youchie/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/youchie/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu 11886-r803 (Youchie Edition)"
      ;;
    "oscam-icam-11886")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-kite888.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-kite888.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-ICam New 11886 (Kite888)"
      ;;
    "oscam-icam-11838")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-11838.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-11838.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-ICam 11838 Classic (Kite888)"
      ;;
    "oscam-audi06-11833")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11833.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11833.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Smod 11833-r802 (Audi06_19)"
      ;;
    "oscam-levi-11827")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11827.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11827.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu 11827-r802 (Levi45)"
      ;;
    "oscam-linuxsat25-11725")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/linuxsat25/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/linuxsat25/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam 11725-r798 Classic (Linuxsat25)"
      ;;
    "oscam-audi06-11578")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11578.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11578.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam 11578-r798 Legacy (Py2 / OE2.0)"
      ;;
    "revcam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="RevCam V2 Universal (الراف كام)"
      ;;
    "ultracam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraCam Universal (MOHAMED_OS / ElieSat)"
      ;;
    "xstreamity")
      API_URL="https://api.github.com/repos/kiddac/XStreamity/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh'
      PLUGIN_NAME="XStreamity"
      ;;
    "xklass")
      API_URL="https://api.github.com/repos/kiddac/XKlass/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xklass/xklass.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xklass/xklass.sh -O - | /bin/sh'
      PLUGIN_NAME="XKlass"
      ;;
    "bouquetmakerxtream")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bouquetmakerxtream/bouquetmakerxtream.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bouquetmakerxtream/bouquetmakerxtream.sh -O - | /bin/sh'
      PLUGIN_NAME="BouquetMakerXtream"
      ;;
    "multistalker-pro")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multistalker-pro/multistalkerpro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multistalker-pro/multistalkerpro.sh -O - | /bin/sh'
      PLUGIN_NAME="MultiStalker Pro"
      ;;
    "e2m3u2bouquet")
      API_URL="https://api.github.com/repos/pepsik-kiev/e2m3u2bouquet/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2m3u2bouquet/e2m3u2bouquet.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2m3u2bouquet/e2m3u2bouquet.sh -O - | /bin/sh'
      PLUGIN_NAME="E2m3u2bouquet (Dorik Mod)"
      ;;
    "vavoo-live")
      API_URL="https://api.github.com/repos/Belfagor2005/vavoo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Belfagor2005/vavoo/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Belfagor2005/vavoo/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Vavoo Stream Live"
      ;;
    "footonsat")
      API_URL="https://api.github.com/repos/ziko-ZR1/FootOnsat/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/FootOnsat/main/Download/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/FootOnsat/main/Download/install.sh -O - | /bin/sh'
      PLUGIN_NAME="FootOnsat"
      ;;
    "e2iplayer")
      API_URL="https://gitlab.com/api/v4/projects/zadmario%2Fe2iplayer/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (ElieSat Main Edition)"
      ;;
    "youtube-e2")
      API_URL="https://api.github.com/repos/Taapat/enigma2-plugin-youtube/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/youtube/youtube.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/youtube/youtube.sh -O - | /bin/sh'
      PLUGIN_NAME="YouTube-E2 (Taapat Mod)"
      ;;
    "subssupport")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      PLUGIN_NAME="Subssupport (MOHAMED_OS Mod)"
      ;;
    "rytec-epg-sources")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-epgimport-rytec'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-epgimport-rytec'
      PLUGIN_NAME="Rytec EPG Sources Pack"
      ;;
    "epgimport-dorik")
      API_URL="https://api.github.com/repos/pepsik-kiev/EPGImport/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/epgimport-mod-dorik1972/epgimport-mod-dorik1972.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/epgimport-mod-dorik1972/epgimport-mod-dorik1972.sh -O - | /bin/sh'
      PLUGIN_NAME="EPGImport (Dorik1972 Mod)"
      ;;
    "epg-grabber-ziko")
      API_URL="https://api.github.com/repos/ziko-ZR1/Epg-plugin/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/Epg-plugin/master/Download/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/Epg-plugin/master/Download/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="EPG Grabber"
      ;;
    "arabicsavior")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/ArabicSavior/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/ArabicSavior/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ArabicSavior"
      ;;
    "aglare-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/aglare-fhd/aglare-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/aglare-fhd/aglare-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Aglare-FHD Skin"
      ;;
    "nitroadvance-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/nitro/nitro-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/nitro/nitro-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="NitroAdvance FHD"
      ;;
    "slyk-1080-r19")
      API_URL="https://api.github.com/repos/kiddac/Slyk_1080_R19/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      PLUGIN_NAME="Slyk 1080 R19"
      ;;
    "fullhdline")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      PLUGIN_NAME="FullHDLine Skin"
      ;;
    "slyk-q-1080")
      API_URL="https://api.github.com/repos/kiddac/Slyk_Q_1080/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      PLUGIN_NAME="Slyk Q 1080 (SkyQ)"
      ;;
    "slyk-onyx-1080")
      API_URL="https://api.github.com/repos/kiddac/Slyk_Onyx_1080/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/kiddac/Slyk_Onyx_1080/archive/refs/heads/master.tar.gz -O /tmp/slyk_onyx.tar.gz && tar -xzf /tmp/slyk_onyx.tar.gz -C /tmp && cp -rf /tmp/Slyk_Onyx_1080-master/Slyk_Onyx_1080/usr/* /usr/ && rm -rf /tmp/slyk_onyx.tar.gz /tmp/Slyk_Onyx_1080-master'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/kiddac/Slyk_Onyx_1080/archive/refs/heads/master.tar.gz -O /tmp/slyk_onyx.tar.gz && tar -xzf /tmp/slyk_onyx.tar.gz -C /tmp && cp -rf /tmp/Slyk_Onyx_1080-master/Slyk_Onyx_1080/usr/* /usr/ && rm -rf /tmp/slyk_onyx.tar.gz /tmp/Slyk_Onyx_1080-master'
      PLUGIN_NAME="Slyk Onyx 1080"
      ;;
    "glamour-aura-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/xdreamy/xdreamy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/xdreamy/xdreamy.sh -O - | /bin/sh'
      PLUGIN_NAME="Glamour Aura FHD"
      ;;
    "odreamy-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/odreamy/odreamy-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/odreamy/odreamy-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="oDreamy-FHD Skin"
      ;;
    "youchie-pli-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/youchie-pli-fhd/youchie-pli-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/youchie-pli-fhd/youchie-pli-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Youchie-PLI-FHD Skin"
      ;;
    "blackharmony-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/black-neon/black-neon-xp-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/black-neon/black-neon-xp-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Black-Neon XP FHD / BlackHarmony Style"
      ;;
    "mymetrix-fhd")
      API_URL=""
      CMD_OPKG='opkg update && opkg install enigma2-plugin-skins-metrixhd'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-skins-metrixhd'
      PLUGIN_NAME="MyMetrixFHD / MetrixHD Mod"
      ;;
    "pd1loi-fhd")
      API_URL=""
      CMD_OPKG='opkg update && opkg install enigma2-plugin-skins-pd1loi-hd-night'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-skins-pd1loi-hd-night'
      PLUGIN_NAME="PD1LOI-FullHD Skin"
      ;;
    "fury-fhd-skin")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Fury-FHD Skin (Official)"
      ;;
    "wireguard-vpn")
      API_URL="https://api.github.com/repos/m4dhouse/WireGuard/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/wireguard-vpn/wireguard-vpn.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/wireguard-vpn/wireguard-vpn.sh -O - | /bin/sh'
      PLUGIN_NAME="WireGuard VPN"
      ;;
    "raedquicksignal")
      API_URL="https://api.github.com/repos/fairbird/RaedQuickSignal/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="RaedQuickSignal"
      ;;
    "serviceapp")
      API_URL="https://api.github.com/repos/mx3L/serviceapp/commits?per_page=1"
      CMD_OPKG='opkg update && opkg install enigma2-plugin-systemplugins-serviceapp exteplayer3 gstplayer'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-systemplugins-serviceapp exteplayer3'
      PLUGIN_NAME="ServiceApp (Exteplayer3 / Gstplayer)"
      ;;
    "backupsuite")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh'
      PLUGIN_NAME="BackupSuite (Full Image Backup)"
      ;;
    "foreca-weather")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/foreca/foreca.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/foreca/foreca.sh -O - | /bin/sh'
      PLUGIN_NAME="Foreca Weather"
      ;;
    "cacheflush")
      API_URL=""
      CMD_OPKG='opkg update && opkg install enigma2-plugin-extensions-cacheflush'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-extensions-cacheflush'
      PLUGIN_NAME="CacheFlush"
      ;;
    "skyblue-auto-picons")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Open SkyBlue Auto-Picon Studio directly inside Picons or Skins section on your receiver!"'
      CMD_DPKG='echo "[mizou1984] Open SkyBlue Auto-Picon Studio directly inside Picons or Skins section on your receiver!"'
      PLUGIN_NAME="SkyBlue Smart Auto-Picon Studio (By Receiver Satellites)"
      ;;
    "chocholousek-picons")
      API_URL="https://api.github.com/repos/s3n0/e2plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup -O - | bash -s install'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup -O - | bash -s install'
      PLUGIN_NAME="Chocholousek Picons"
      ;;
    "mohamed-os-feed")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/scripts/-/raw/main/feed/eliesat-feed.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/scripts/-/raw/main/feed/eliesat-feed.sh -O - | /bin/sh'
      PLUGIN_NAME="MOHAMED_OS Universal Feed"
      ;;
    "subsupport-hub")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      PLUGIN_NAME="SubSupport"
      ;;
    "subsupport-pro")
      API_URL="https://api.github.com/repos/popking159/SubsSupportPro/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/SubsSupportPro/main/myinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/SubsSupportPro/main/myinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="SubSupport Pro"
      ;;
    "ai-subtitle")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitles/aisubtitles.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitles/aisubtitles.sh -O - | /bin/sh'
      PLUGIN_NAME="AI Subtitle (AISubtitles)"
      ;;
    "translate-ai")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/translateai/translateai.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/translateai/translateai.sh -O - | /bin/sh'
      PLUGIN_NAME="Translate AI"
      ;;
    "mawaqit")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mawaqit/mawaqit.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mawaqit/mawaqit.sh -O - | /bin/sh'
      PLUGIN_NAME="Mawaqit (بلوجن مواقيت)"
      ;;
    "e2-picons")
      API_URL="https://api.github.com/repos/kiddac/E2_Piconizer/commits?per_page=1"
      CMD_OPKG='rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master && wget -q "--no-check-certificate" https://github.com/kiddac/E2_Piconizer/archive/refs/heads/master.tar.gz -O /tmp/e2piconizer.tar.gz && tar -xzf /tmp/e2piconizer.tar.gz -C /tmp && cp -rf /tmp/E2_Piconizer-master/E2Piconizer/usr/* /usr/ && rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master'
      CMD_DPKG='rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master && wget -q "--no-check-certificate" https://github.com/kiddac/E2_Piconizer/archive/refs/heads/master.tar.gz -O /tmp/e2piconizer.tar.gz && tar -xzf /tmp/e2piconizer.tar.gz -C /tmp && cp -rf /tmp/E2_Piconizer-master/E2Piconizer/usr/* /usr/ && rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master'
      PLUGIN_NAME="E2Picons (E2Piconizer)"
      ;;
    "ch-logo-changer")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/chlogochanger/chlogochanger.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/chlogochanger/chlogochanger.sh -O - | /bin/sh'
      PLUGIN_NAME="Ch Logo Changer"
      ;;
    "ciefp-picon-manager")
      API_URL="https://api.github.com/repos/ciefp/CiefpPiconManager/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPiconManager/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPiconManager/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ciefp Picon Manager"
      ;;
    "picon-updater")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='opkg install enigma2-plugin-extensions-piconsupdater || wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/piconinstaller/piconinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/piconinstaller/piconinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="Picon Updater"
      ;;
    "raed-black-picon")
      API_URL="https://api.github.com/repos/fairbird/RaedQuickSignal/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerBlackPicons.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerBlackPicons.sh -O - | /bin/sh'
      PLUGIN_NAME="Raed Black Picon (Read Black Picon)"
      ;;
    "raed-white-picon")
      API_URL="https://api.github.com/repos/fairbird/RaedQuickSignal/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerWhitePicons.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerWhitePicons.sh -O - | /bin/sh'
      PLUGIN_NAME="Raed White Picon (Read White Picon)"
      ;;
    "image-downloader-plugin")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/image-downloader/image-downloader.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/image-downloader/image-downloader.sh -O - | /bin/sh'
      PLUGIN_NAME="Image Downloader (Flash Online)"
      ;;
    "multiboot-flashonline")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multiboot-flashonline/multiboot-flashonline.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multiboot-flashonline/multiboot-flashonline.sh -O - | /bin/sh'
      PLUGIN_NAME="MultiBoot FlashOnline"
      ;;
    "image-egami")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] EGAMI Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://image.egami-image.com/index.php?open=$BOX | grep -oE "egami-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://image.egami-image.com/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / Flash Online!"; else echo "[mizou1984] Box $BOX: Visit https://egami-image.com or install Image Downloader plugin from this Images menu."; fi'
      CMD_DPKG='echo "[mizou1984] EGAMI Official Portal: https://egami-image.com — Install Image Downloader plugin from this menu for online flashing."'
      PLUGIN_NAME="EGAMI Image (11.0 Live — Select Box)"
      ;;
    "image-openpli")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenPLi Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://downloads.openpli.org/builds/$BOX/ | grep -oE "openpli-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://downloads.openpli.org/builds/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / ofgwrite!"; else echo "[mizou1984] Box $BOX: Visit https://openpli.org/download or use Image Downloader plugin in this menu."; fi'
      CMD_DPKG='echo "[mizou1984] OpenPLi Official Portal: https://openpli.org/download"'
      PLUGIN_NAME="OpenPLi Image (9.2 Live — All Boxes)"
      ;;
    "image-openbh")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenBH Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://images.openbh.net/index.php?open=$BOX | grep -oE "openbh-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://images.openbh.net/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / Flash Online!"; else echo "[mizou1984] Box $BOX: Visit https://images.openbh.net or install Image Downloader plugin from this menu."; fi'
      CMD_DPKG='echo "[mizou1984] OpenBH Official Portal: https://images.openbh.net"'
      PLUGIN_NAME="OpenBH Image (6.0 Live — All Boxes)"
      ;;
    "image-blackhole")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "===================================================="; echo "[mizou1984] BlackHole Official Image (Vu+ Receivers)"; echo "Detected Box: $BOX | Arch: $(uname -m)"; echo "Official Vu+ BlackHole Portal: https://www.vuplus-community.net"; echo "OpenBlackHole Modern Py3 Portal: https://images.openbh.net"; echo "Tip: For direct TV flashing install Image Downloader plugin above."; echo "===================================================="'
      CMD_DPKG='echo "[mizou1984] BlackHole Official Portal: https://www.vuplus-community.net (Vu+ receivers only)"'
      PLUGIN_NAME="BlackHole / OpenBH Vu+ (Live — All Vu+)"
      ;;
    "image-openatv")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenATV 8.0 Image Fetcher | Box: $BOX | Save: $DIR"; LINK=$(wget -qO- --no-check-certificate "https://images.mynonpublic.com/openatv/json/$BOX" | grep -oE "https:\\/\\/images\.mynonpublic\.com\\/openatv\\/8\.0\\/[^\"]+\.zip" | tail -n 1 | sed "s#\\\\/#/#g"); if [ -z "$LINK" ]; then LINK=$(wget -qO- --no-check-certificate "https://images.mynonpublic.com/openatv/json/$BOX" | grep -oE "https:\\/\\/images\.mynonpublic\.com\\/openatv\\/8\.[01]\\/[^\"]+\.zip" | tail -n 1 | sed "s#\\\\/#/#g"); fi; if [ -n "$LINK" ]; then FILE=$(basename "$LINK"); echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "$LINK" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Menu > Setup > Software Management > Flash Online!"; else echo "[mizou1984] Box $BOX: Visit https://images.mynonpublic.com/openatv/index.php?v=8.0&open=$BOX"; fi'
      CMD_DPKG='echo "[mizou1984] OpenATV 8.0 Official Portal: https://images.mynonpublic.com/openatv/index.php?v=8.0"'
      PLUGIN_NAME="OpenATV Image (8.0 / 8.1 Live — 336+ Boxes)"
      ;;
    "image-openspa")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenSPA 8.4 | Box: $BOX | Portal: https://openspa.webhop.info"; echo "Install Image Downloader plugin above to flash OpenSPA directly online."'
      CMD_DPKG='echo "[mizou1984] OpenSPA Official Portal: https://openspa.webhop.info"'
      PLUGIN_NAME="OpenSPA Image (Live — All Boxes)"
      ;;
    "image-openvix")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] OpenViX 6.7 | Box: $BOX | Official Downloads: https://www.openvix.co.uk/index.php/downloads/"; echo "Install Image Downloader plugin in this menu for one-click online flashing."'
      CMD_DPKG='echo "[mizou1984] OpenViX Official Portal: https://www.openvix.co.uk/index.php/downloads/"'
      PLUGIN_NAME="OpenViX Image (6.9 Live — 71+ Boxes)"
      ;;
    "image-pure2")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] PurE2 7.4 | Box: $BOX | Official Portal: https://www.pur-e2.club/OU/images/7.4/"; echo "Tip: Use Image Downloader plugin above to flash PurE2 directly from TV."'
      CMD_DPKG='echo "[mizou1984] PurE2 Official Portal: https://www.pur-e2.club/OU/images/7.4/"'
      PLUGIN_NAME="PurE2 Image (7.6 Live — All Boxes)"
      ;;
    "image-openhdf")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenHDF 7.5 Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://v75.hdfreaks.cc/$BOX/ | grep -oE "openhdf-7\.5-[0-9A-Za-z._-]+\.zip" | tail -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://v75.hdfreaks.cc/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE!"; else echo "[mizou1984] Box $BOX: Visit https://v75.hdfreaks.cc/$BOX/"; fi'
      CMD_DPKG='echo "[mizou1984] OpenHDF 7.5 Official Portal: https://v75.hdfreaks.cc/"'
      PLUGIN_NAME="OpenHDF Image (7.5 Live — 74+ Boxes)"
      ;;
    "image-opendroid")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] OpenDroid 7.5 | Box: $BOX | Official Portal: https://opendroid.org"; echo "Install Image Downloader plugin above for direct TV flashing."'
      CMD_DPKG='echo "[mizou1984] OpenDroid Official Portal: https://opendroid.org"'
      PLUGIN_NAME="OpenDroid Image (8.1.2 Live — All Boxes)"
      ;;
    "image-vti")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] VTi 15.0.02 (Vu+ Exclusive) | Box: $BOX"; echo "Official Portal: https://www.vuplus-support.org/wbb4/vtisoftware/"'
      CMD_DPKG='echo "[mizou1984] VTi Official Portal: https://www.vuplus-support.org/wbb4/vtisoftware/"'
      PLUGIN_NAME="VTi Image (Vu+ Team 15.0.02 Official)"
      ;;
    "image-dreamos")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] DreamOS / GP4.2 | Box: $BOX | Portal: https://dreamboxupdate.com"'
      CMD_DPKG='BOX=$(cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] DreamOS / GP4.2 | Box: $BOX | Portal: https://dreamboxupdate.com"'
      PLUGIN_NAME="DreamOS / GP4.2 (Dreambox Official)"
      ;;
    "image-hdsatelit")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Open HDSatelit 0.8.0 inside mizou1984 TV Store to browse all boxes & download latest .zip from https://stb.hdsatelit.com/en/receptoare/"'
      CMD_DPKG='echo "[mizou1984] HDSatelit 0.8.0 Official Portal: https://stb.hdsatelit.com/en/receptoare/"'
      PLUGIN_NAME="HDSatelit Image (0.8.0 Live — All Boxes)"
      ;;
    "image-hyperion")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Open Hyperion zukonMOD inside mizou1984 TV Store to browse all boxes & download latest .zip from https://zukon.pl/app.php/downloadsystem"'
      CMD_DPKG='echo "[mizou1984] Hyperion zukonMOD Portal: https://zukon.pl/app.php/downloadsystem"'
      PLUGIN_NAME="Hyperion zukonMOD (PKTeam X.2 Live — All Boxes)"
      ;;
    "neoboot")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.65.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.65.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot (MultiBoot)"
      ;;
    "neoboot-duo4k")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-duo4k.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-duo4k.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot (Vu+ Duo 4K / 4K SE Edition)"
      ;;
    "egamiboot")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/egamiboot/egamiboot.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/egamiboot/egamiboot.sh -O - | /bin/sh'
      PLUGIN_NAME="EGAMI Boot (MultiBoot)"
      ;;
    "openmultiboot")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/openmultiboot/openmultiboot-2.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/openmultiboot/openmultiboot-2.6.sh -O - | /bin/sh'
      PLUGIN_NAME="OpenMultiboot"
      ;;
    "barryallen")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/barryallen/barryallen.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/barryallen/barryallen.sh -O - | /bin/sh'
      PLUGIN_NAME="BarryAllen MultiBoot (DreamOS)"
      ;;
    "iptosat")
      API_URL=""
      CMD_OPKG='wget -q --no-check-certificate -O /tmp/iptosat.tar.gz https://github.com/zKhadiri/IPtoSAT/archive/refs/heads/main.tar.gz && tar -xzf /tmp/iptosat.tar.gz -C /tmp && mkdir -p /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT && cp -rf /tmp/IPtoSAT-main/src/IPtoSAT/* /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT/ && [ -f /etc/enigma2/iptosat.json ] || cp -f /tmp/IPtoSAT-main/src/etc/enigma2/iptosat.json /etc/enigma2/iptosat.json 2>/dev/null; rm -rf /tmp/iptosat.tar.gz /tmp/IPtoSAT-main && echo "[mizou1984] IPtoSAT installed! Restart Enigma2 GUI."'
      CMD_DPKG='wget -q --no-check-certificate -O /tmp/iptosat.tar.gz https://github.com/zKhadiri/IPtoSAT/archive/refs/heads/main.tar.gz && tar -xzf /tmp/iptosat.tar.gz -C /tmp && mkdir -p /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT && cp -rf /tmp/IPtoSAT-main/src/IPtoSAT/* /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT/ && [ -f /etc/enigma2/iptosat.json ] || cp -f /tmp/IPtoSAT-main/src/etc/enigma2/iptosat.json /etc/enigma2/iptosat.json 2>/dev/null; rm -rf /tmp/iptosat.tar.gz /tmp/IPtoSAT-main && echo "[mizou1984] IPtoSAT installed! Restart Enigma2 GUI."'
      PLUGIN_NAME="IPtoSAT"
      ;;
    "jedimakerxtream")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/jedimakerxtream/jedimakerxtream.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/jedimakerxtream/jedimakerxtream.sh -O - | /bin/sh'
      PLUGIN_NAME="JediMakerXtream"
      ;;
    "server-coloring")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ServerColoring (Yassin7 / Fury)"
      ;;
    "oaweather")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oaweather/oaweather.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oaweather/oaweather.sh -O - | /bin/sh'
      PLUGIN_NAME="OAWeather (Weather Plugin)"
      ;;
    "weather-msn")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weathermsn/weathermsn.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weathermsn/weathermsn.sh -O - | /bin/sh'
      PLUGIN_NAME="MSN Weather"
      ;;
    "theweather")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/theweather/theweather.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/theweather/theweather.sh -O - | /bin/sh'
      PLUGIN_NAME="TheWeather"
      ;;
    "visualweather")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/visualweather/visualweather.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/visualweather/visualweather.sh -O - | /bin/sh'
      PLUGIN_NAME="VisualWeather"
      ;;
    "weatherplugin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weatherplugin/weatherplugin.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weatherplugin/weatherplugin.sh -O - | /bin/sh'
      PLUGIN_NAME="WeatherPlugin (Classic)"
      ;;
    "skyblue-smartaddons")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/smartaddonspanel/smartaddonspanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/smartaddonspanel/smartaddonspanel.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — SmartAddons & Plugins Hub"
      ;;
    "skyblue-boxtools")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/boxtools/boxtools.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/boxtools/boxtools.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — BoxTools & System Optimizer"
      ;;
    "skyblue-tvaddon")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvaddon/tvaddon.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvaddon/tvaddon.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — TVAddon & Stream Suite"
      ;;
    "skyblue-tvmanager")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvmanager/tvmanager.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvmanager/tvmanager.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — TVManager & Softcam Control"
      ;;
    "mohammed-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mido00020/MohammedSkin/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mido00020/MohammedSkin/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="MohammedSkin FHD"
      ;;
    "advanced-bootlogo")
      API_URL=""
      CMD_OPKG='rm -f /tmp/advbootlogo.tar.gz && (wget --no-check-certificate -q -O /tmp/advbootlogo.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/advancedbootlogo/advancedbootlogo.tar.gz || curl -fsSLk -o /tmp/advbootlogo.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/advancedbootlogo/advancedbootlogo.tar.gz) && tar -xzf /tmp/advbootlogo.tar.gz -C / && rm -f /tmp/advbootlogo.tar.gz && echo "[mizou1984] Advanced Bootlogo Manager installed!"'
      CMD_DPKG='echo "[mizou1984] Advanced Bootlogo Manager requires Python 3 (OE2.0) and has no DreamOS .deb package. Please install BootlogoSwap Merlin or BootLogoSwapper instead." && exit 1'
      PLUGIN_NAME="Advanced Bootlogo Manager (Python 3 / OE2.0)"
      ;;
    "bootlogoswap-merlin")
      API_URL="https://api.github.com/repos/emilnabil/dreambox/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/BootlogoSwap-Merlin.tar.gz && (wget --no-check-certificate -q -O /tmp/BootlogoSwap-Merlin.tar.gz https://raw.githubusercontent.com/emilnabil/dreambox/main/BootlogoSwap-Merlin.tar.gz || curl -fsSLk -o /tmp/BootlogoSwap-Merlin.tar.gz https://raw.githubusercontent.com/emilnabil/dreambox/main/BootlogoSwap-Merlin.tar.gz) && tar -xzf /tmp/BootlogoSwap-Merlin.tar.gz -C / && rm -f /tmp/BootlogoSwap-Merlin.tar.gz && echo "[mizou1984] BootlogoSwap Merlin installed!"'
      CMD_DPKG='rm -f /tmp/BootlogoSwap-Merlin.tar.gz && (wget --no-check-certificate -q -O /tmp/BootlogoSwap-Merlin.tar.gz https://raw.githubusercontent.com/emilnabil/dreambox/main/BootlogoSwap-Merlin.tar.gz || curl -fsSLk -o /tmp/BootlogoSwap-Merlin.tar.gz https://raw.githubusercontent.com/emilnabil/dreambox/main/BootlogoSwap-Merlin.tar.gz) && tar -xzf /tmp/BootlogoSwap-Merlin.tar.gz -C / && rm -f /tmp/BootlogoSwap-Merlin.tar.gz && echo "[mizou1984] BootlogoSwap Merlin installed on DreamOS!"'
      PLUGIN_NAME="BootlogoSwap Merlin (DreamOS & OE2.0)"
      ;;
    "bootlogo-eliesat")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/eliesat/bootlogos-eliesat-special-edition-1.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/eliesat/bootlogos-eliesat-special-edition-1.0.sh -O - | /bin/sh'
      PLUGIN_NAME="ElieSat Special Edition 4K Bootlogos"
      ;;
    "bootlogo-euro-sports")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/euro2024/bootlogos-euro2024.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/euro2024/bootlogos-euro2024.sh -O - | /bin/sh'
      PLUGIN_NAME="Euro & Football Sports Bootlogos"
      ;;
    "bootlogo-nature")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/nature/bootlogos-nature.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/nature/bootlogos-nature.sh -O - | /bin/sh'
      PLUGIN_NAME="Nature 4K UHD Bootlogos"
      ;;
    "bootlogo-city")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/city/bootlogos-city.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/city/bootlogos-city.sh -O - | /bin/sh'
      PLUGIN_NAME="City Night 4K Bootlogos"
      ;;
    "bootlogo-moon")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/moon/bootlogos-moon.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/moon/bootlogos-moon.sh -O - | /bin/sh'
      PLUGIN_NAME="Moon & Space 4K Bootlogos"
      ;;
    "bootlogo-ramadan")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/ramadan/bootlogos-ramadan.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/ramadan/bootlogos-ramadan.sh -O - | /bin/sh'
      PLUGIN_NAME="Ramadan & Islamic Bootlogos"
      ;;
    "bootlogo-smart")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/smart/bootlogos-smart.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/smart/bootlogos-smart.sh -O - | /bin/sh'
      PLUGIN_NAME="Smart Minimal 4K Bootlogos"
      ;;
    "bootlogo-kids")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogokids/bootlogokids-stony272.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogokids/bootlogokids-stony272.sh -O - | /bin/sh'
      PLUGIN_NAME="Kids & Animation Bootlogos (Stony272)"
      ;;
    "channels-ciefp-motor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/ciefp-motor/ciefp-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/ciefp-motor/ciefp-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp Settings — All Satellites Motor"
      ;;
    "channels-ciefp-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp Settings Panel (Auto-Updater)"
      ;;
    "channels-morph883")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/morpheus883/morpheus883-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/morpheus883/morpheus883-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Morpheus883 Settings (Pro Motor)"
      ;;
    "channels-vhannibal-motor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/vhannibal/vhannibal-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/vhannibal/vhannibal-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Vhannibal Settings (Italian Motor & Dual)"
      ;;
    "channels-vhannibal-autosetting")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/vhannibal-settings-motor/vhannibal-settings-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/vhannibal-settings-motor/vhannibal-settings-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Vhannibal Autosetting Plugin"
      ;;
    "channels-mohamed-os")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/mohamed-os/mohamed-os-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/mohamed-os/mohamed-os-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="MOHAMED_OS Settings (Nilesat + Motor)"
      ;;
    "channels-novaler-motor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/novaler-motor/novaler-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/novaler-motor/novaler-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Novaler Motor Settings (All Satellites)"
      ;;
    "channels-gioppygio")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/gioppygio/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/gioppygio/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="GioppyGio Settings & Satellites.xml"
      ;;
    "backup-all-in-one-now")
      API_URL=""
      CMD_OPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_all_backup_$TS.tar.gz"; opkg list-installed > /etc/enigma2/installed_packages.txt 2>/dev/null || true; tar -czf "$OUT" /etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] ALL-IN-ONE BACKUP SAVED TO $OUT"'
      CMD_DPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_all_backup_$TS.tar.gz"; tar -czf "$OUT" /etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] ALL-IN-ONE BACKUP SAVED TO $OUT"'
      PLUGIN_NAME="[Backup] All-in-One Backup (Channels + Emus + Subs + Settings)"
      ;;
    "backup-full-image-now")
      API_URL=""
      CMD_OPKG='if [ -x /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh ]; then sh /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh hdd; else echo "[mizou1984] Installing BackupSuite for Full Image Backup..."; wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh; fi'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh'
      PLUGIN_NAME="[Backup] Full Image Backup (الصورة كاملة)"
      ;;
    "backup-channels-now")
      API_URL=""
      CMD_OPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_channels_$TS.tar.gz"; tar -czf "$OUT" /etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] CHANNELS BACKUP SAVED TO $OUT"'
      CMD_DPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_channels_$TS.tar.gz"; tar -czf "$OUT" /etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] CHANNELS BACKUP SAVED TO $OUT"'
      PLUGIN_NAME="[Backup] Channels & Bouquets Backup (باك اب القنوات)"
      ;;
    "backup-emus-subs-now")
      API_URL=""
      CMD_OPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_emus_subs_$TS.tar.gz"; tar -czf "$OUT" /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] EMUS & SUBSCRIPTIONS BACKUP SAVED TO $OUT"'
      CMD_DPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_emus_subs_$TS.tar.gz"; tar -czf "$OUT" /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] EMUS & SUBSCRIPTIONS BACKUP SAVED TO $OUT"'
      PLUGIN_NAME="[Backup] Emus & Subscriptions Backup (الاشتراكات والإيمو)"
      ;;
    "backup-restore-now")
      API_URL=""
      CMD_OPKG='LATEST=$(ls -t /media/hdd/mizou1984_backups/*.tar.gz /media/usb/mizou1984_backups/*.tar.gz /tmp/mizou1984_backups/*.tar.gz 2>/dev/null | head -n 1); if [ -n "$LATEST" ]; then echo "[mizou1984] Restoring $LATEST ..."; tar -xzf "$LATEST" -C / && echo "[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI."; else echo "[mizou1984] No backup archives found yet."; fi'
      CMD_DPKG='LATEST=$(ls -t /media/hdd/mizou1984_backups/*.tar.gz /media/usb/mizou1984_backups/*.tar.gz /tmp/mizou1984_backups/*.tar.gz 2>/dev/null | head -n 1); if [ -n "$LATEST" ]; then echo "[mizou1984] Restoring $LATEST ..."; tar -xzf "$LATEST" -C / && echo "[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI."; else echo "[mizou1984] No backup archives found yet."; fi'
      PLUGIN_NAME="[Restore] Restore Saved Backup (استعادة نسخة احتياطية)"
      ;;
    "backup-flash")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupflashe/backupflashe.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupflashe/backupflashe.sh -O - | /bin/sh'
      PLUGIN_NAME="BackupFlash (Full Image & Online Flash)"
      ;;
    "cccam-adder")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/plugins/refs/heads/main/easy-cccam/easy-cccam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/plugins/refs/heads/main/easy-cccam/easy-cccam.sh -O - | /bin/sh'
      PLUGIN_NAME="CCcam Adder (Easy-CCcam)"
      ;;
    "multicam-adder")
      API_URL=""
      CMD_OPKG='rm -f /tmp/MultiCamAdder.tar.gz && if command -v python3 >/dev/null 2>&1; then URL="https://raw.githubusercontent.com/emilnabil/download-plugins/main/MultiCamAdder/MultiCamAdder_py3.tar.gz"; else URL="https://raw.githubusercontent.com/emilnabil/download-plugins/main/MultiCamAdder/MultiCamAdder_py2.tar.gz"; fi && (wget --no-check-certificate -q -O /tmp/MultiCamAdder.tar.gz "$URL" || curl -fsSLk -o /tmp/MultiCamAdder.tar.gz "$URL") && tar -xzf /tmp/MultiCamAdder.tar.gz -C / && rm -f /tmp/MultiCamAdder.tar.gz && echo "[mizou1984] MultiCamAdder installed!"'
      CMD_DPKG='rm -f /tmp/MultiCamAdder.tar.gz && (wget --no-check-certificate -q -O /tmp/MultiCamAdder.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/MultiCamAdder/MultiCamAdder_Dreambox.tar.gz || curl -fsSLk -o /tmp/MultiCamAdder.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/MultiCamAdder/MultiCamAdder_Dreambox.tar.gz) && tar -xzf /tmp/MultiCamAdder.tar.gz -C / && rm -f /tmp/MultiCamAdder.tar.gz && echo "[mizou1984] MultiCamAdder installed on DreamOS!"'
      PLUGIN_NAME="MultiCamAdder (CCcam / OSCam / NCam)"
      ;;
    "enigma2-reader-adder")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/enigma2readeradder/enigma2readeradder.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/enigma2readeradder/enigma2readeradder.sh -O - | /bin/sh'
      PLUGIN_NAME="Enigma2 Reader Adder (OSCam / NCam / CCcam)"
      ;;
    "dreamosat-xline")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/dreamosatxline/dreamosatxline.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/dreamosatxline/dreamosatxline.sh -O - | /bin/sh'
      PLUGIN_NAME="DreamOSat XLine (CCcam / OSCam Line Adder)"
      ;;
    "cccam-info")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/cccaminfo/cccaminfo.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/cccaminfo/cccaminfo.sh -O - | /bin/sh'
      PLUGIN_NAME="CCcam Info"
      ;;
    "oscam-status")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oscam-status/oscam-status.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oscam-status/oscam-status.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam Status Viewer"
      ;;
    "freeserver-mino60")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/freeserver/freeserver.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/freeserver/freeserver.sh -O - | /bin/sh'
      PLUGIN_NAME="FreeServer (Mino60 Free CCcam / OSCam)"
      ;;
    "levi45-freeserver")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/levi45-freeserver/levi45-freeserver.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/levi45-freeserver/levi45-freeserver.sh -O - | /bin/sh'
      PLUGIN_NAME="Levi45 FreeServer"
      ;;
    "simple-zoom-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/simple-zoom-panel/simple-zoom-panel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/simple-zoom-panel/simple-zoom-panel.sh -O - | /bin/sh'
      PLUGIN_NAME="Simple Zoom Panel (Free Servers)"
      ;;
    "zoom-freeserver")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zoom/zoom.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zoom/zoom.sh -O - | /bin/sh'
      PLUGIN_NAME="Zoom FreeServer (CFG Zoom Final)"
      ;;
    "server-eaglesat")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/servereaglesat/servereaglesat.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/servereaglesat/servereaglesat.sh -O - | /bin/sh'
      PLUGIN_NAME="Server EagleSat (Free Servers)"
      ;;
    "skyblue-player")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zouplayer/zouplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zouplayer/zouplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue Player (IPTV & VOD Media Player)"
      ;;
    "skyblue-subtitle-e2")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitle-hybrid/aisubtitle-hybrid.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitle-hybrid/aisubtitle-hybrid.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Subtitle E2 (Hybrid AI & Online Subtitles)"
      ;;
    "ciefp-opensubtitles")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOpenSubtitles/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOpenSubtitles/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp OpenSubtitles"
      ;;
    "dish-pointer")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpDishPointer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpDishPointer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Dish Pointer (CiefpDishPointer)"
      ;;
    "screen-grab")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpScreenGrab/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpScreenGrab/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Screen Grab (CiefpScreenGrab)"
      ;;
    "screen-grabber")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/screengrabber/screengrabber.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/screengrabber/screengrabber.sh -O - | /bin/sh'
      PLUGIN_NAME="ScreenGrabber"
      ;;
    "shoot-your-screen")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/shootyourscreen/shootyourscreen.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/shootyourscreen/shootyourscreen.sh -O - | /bin/sh'
      PLUGIN_NAME="ShootYourScreen"
      ;;
    "internet-speedtest")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/internetspeedtest/internet-speed-test.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/internetspeedtest/internet-speed-test.sh -O - | /bin/sh'
      PLUGIN_NAME="Internet SpeedTest"
      ;;
    "e2-doctor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/E2-Doctor-Plugin/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/E2-Doctor-Plugin/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2 Doctor (System Diagnostic & Auto-Repair)"
      ;;
    "xcplugin-iptv")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xcplugin-forever/xcplugin-forever.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xcplugin-forever/xcplugin-forever.sh -O - | /bin/sh'
      PLUGIN_NAME="XCplugin IPTV (XCPlugin Forever)"
      ;;
    "xtraevent-7-1")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/xtraevent.tar.gz && (wget --no-check-certificate -q -O /tmp/xtraevent.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/new/xtraevent.tar.gz || curl -fsSLk -o /tmp/xtraevent.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/new/xtraevent.tar.gz) && tar -xzf /tmp/xtraevent.tar.gz -C / && rm -f /tmp/xtraevent.tar.gz && echo "[mizou1984] XtraEvent v7.1 installed!"'
      CMD_DPKG='rm -f /tmp/xtraevent.tar.gz && (wget --no-check-certificate -q -O /tmp/xtraevent.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/new/xtraevent.tar.gz || curl -fsSLk -o /tmp/xtraevent.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/new/xtraevent.tar.gz) && tar -xzf /tmp/xtraevent.tar.gz -C / && rm -f /tmp/xtraevent.tar.gz && echo "[mizou1984] XtraEvent v7.1 installed!"'
      PLUGIN_NAME="XtraEvent v7.1 (ElieSat Latest Py3)"
      ;;
    "xtraevent-6-890")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent-6.890.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent-6.890.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.890 (All-Python Latest)"
      ;;
    "xtraevent-6-840")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent/xtraevent-6.840.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent/xtraevent-6.840.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.840 (Python 3 Mod)"
      ;;
    "xtraevent-6-7")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.7.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.7.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.7 (ElieSat Edition)"
      ;;
    "xtraevent-6-6")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.6.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.6 (Stable)"
      ;;
    "xtraevent-5-3")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-5.3.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-5.3.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v5.3 (Light Edition)"
      ;;
    "xtraevent-4-6")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/emil237/download-plugins/raw/main/Xtraevent-v4.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/emil237/download-plugins/raw/main/Xtraevent-v4.6.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v4.6 (Py2/Py3)"
      ;;
    "xtraevent-mnasr")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/popking159/xtraeventplugin/raw/main/xtraevent-install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/popking159/xtraeventplugin/raw/main/xtraevent-install.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent Mod (by M.Nasr)"
      ;;
    "quran-mizouh")
      API_URL="https://api.github.com/repos/mizouh1984/quran_mizouh/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/install_quran_mizouh_allinone.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/install_quran_mizouh_allinone.sh -O - | /bin/sh'
      PLUGIN_NAME="Quran Reader - mizouh (قارئ القرآن)"
      ;;
    "hd-glass-17")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      PLUGIN_NAME="HD Glass 17 (FullHDGlass17)"
      ;;
    "kraven-hd")
      API_URL=""
      CMD_OPKG='rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && mkdir -p /tmp/kravenhd_extract && (wget --no-check-certificate -q -O /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenhd.tar.gz -C /tmp/kravenhd_extract && cp -rf /tmp/kravenhd_extract/KravenHD-master/usr / && ([ -d /tmp/kravenhd_extract/KravenHD-master/etc ] && cp -rf /tmp/kravenhd_extract/KravenHD-master/etc / || true) && rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && echo "[mizou1984] KravenHD installed! Open KravenHD plugin & press GREEN to activate."'
      CMD_DPKG='rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && mkdir -p /tmp/kravenhd_extract && (wget --no-check-certificate -q -O /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenhd.tar.gz -C /tmp/kravenhd_extract && cp -rf /tmp/kravenhd_extract/KravenHD-master/usr / && ([ -d /tmp/kravenhd_extract/KravenHD-master/etc ] && cp -rf /tmp/kravenhd_extract/KravenHD-master/etc / || true) && rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && echo "[mizou1984] KravenHD installed! Open KravenHD plugin & press GREEN to activate."'
      PLUGIN_NAME="KravenHD Skin"
      ;;
    "kraven-fhd")
      API_URL=""
      CMD_OPKG='rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && mkdir -p /tmp/kravenfhd_extract && (wget --no-check-certificate -q -O /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenfhd.tar.gz -C /tmp/kravenfhd_extract && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/usr / && ([ -d /tmp/kravenfhd_extract/KravenFHD-master/etc ] && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/etc / || true) && rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && echo "[mizou1984] KravenFHD installed! Open KravenFHD plugin & press GREEN to activate."'
      CMD_DPKG='rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && mkdir -p /tmp/kravenfhd_extract && (wget --no-check-certificate -q -O /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenfhd.tar.gz -C /tmp/kravenfhd_extract && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/usr / && ([ -d /tmp/kravenfhd_extract/KravenFHD-master/etc ] && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/etc / || true) && rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && echo "[mizou1984] KravenFHD installed! Open KravenFHD plugin & press GREEN to activate."'
      PLUGIN_NAME="KravenFHD Skin (1080p)"
      ;;
    "skyblue-display-studio")
      API_URL=""
      CMD_OPKG='rm -f /tmp/enigma2-display-skins.ipk && (wget --no-check-certificate -q -O /tmp/enigma2-display-skins.ipk https://raw.githubusercontent.com/emilnabil/download-plugins/main/enigma2-display-skins.ipk || curl -fsSLk -o /tmp/enigma2-display-skins.ipk https://raw.githubusercontent.com/emilnabil/download-plugins/main/enigma2-display-skins.ipk) && opkg install --force-overwrite /tmp/enigma2-display-skins.ipk && rm -f /tmp/enigma2-display-skins.ipk'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/lcdskin/lcdskin-1.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Display Studio (LCD/VFD Display Skins)"
      ;;
    "lcd4linux")
      API_URL=""
      CMD_OPKG='opkg update && (for _d in python3-dateutil python3-pillow python3-six python3-simplejson python-dateutil; do opkg install "$_d" >/dev/null 2>&1 || true; done) && opkg install enigma2-plugin-extensions-lcd4linux && echo "[mizou1984] Lcd4linux + python3-dateutil ready! Configure via Menu -> Plugins -> Lcd4linux or mizou1984 LCD Studio."'
      CMD_DPKG='apt-get update && (for _d in python3-dateutil python3-pillow python3-six python3-simplejson; do apt-get install -y "$_d" >/dev/null 2>&1 || true; done) && apt-get install -y enigma2-plugin-extensions-lcd4linux && echo "[mizou1984] Lcd4linux + dependencies installed on DreamOS!"'
      PLUGIN_NAME="Lcd4linux (Color Front-Panel LCD/OLED Controller)"
      ;;
    "ciefp-oscam-editor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp OSCam Editor"
      ;;
    "skyblue-football-events")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/footscores/footscores.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/footscores/footscores.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Football Events (FootScores)"
      ;;
    "mount-manager")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/systemplugins/-/raw/main/mountmanager/mountmanager.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/systemplugins/-/raw/main/mountmanager/mountmanager.sh -O - | /bin/sh'
      PLUGIN_NAME="Mount Manager (HDD / USB / SD Mount Tool)"
      ;;
    "skyblue-blindscan")
      API_URL=""
      CMD_OPKG='opkg update >/dev/null 2>&1 || true; opkg install --force-overwrite enigma2-plugin-systemplugins-blindscan >/dev/null 2>&1 || true; (wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/feedsfinder/feedsfinder.sh -O - | /bin/sh) || true; SB="/usr/lib/enigma2/python/Plugins/Extensions/SkyBlueBlindScan"; mkdir -p "$SB"; touch "$SB/__init__.py"; printf "%s\n" "from Plugins.Plugin import PluginDescriptor" "from Screens.MessageBox import MessageBox" "def _open_bs(session, **kwargs):" "    for mod, cls in ((\"Plugins.SystemPlugins.Blindscan.plugin\", \"Blindscan\"), (\"Plugins.Extensions.FeedsFinder.plugin\", \"FeedsFinder\")):" "        try:" "            m = __import__(mod, fromlist=[cls])" "            session.open(getattr(m, cls))" "            return" "        except Exception:" "            pass" "    session.open(MessageBox, \"SkyBlueBlindScan: Blindscan tuner module not loaded for this tuner.\", MessageBox.TYPE_INFO, timeout=5)" "def Plugins(**kwargs):" "    return [PluginDescriptor(name=\"SkyBlueBlindScan\", description=\"SkyBlue BlindScan & Sat Feed Finder\", where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU], fnc=_open_bs)]" > "$SB/plugin.py"; echo "[mizou1984] SkyBlueBlindScan installed cleanly!"'
      CMD_DPKG='apt-get update >/dev/null 2>&1 || true; apt-get install -y enigma2-plugin-systemplugins-blindscan >/dev/null 2>&1 || true; (wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/feedsfinder/feedsfinder.sh -O - | /bin/sh) || true; SB="/usr/lib/enigma2/python/Plugins/Extensions/SkyBlueBlindScan"; mkdir -p "$SB"; touch "$SB/__init__.py"; printf "%s\n" "from Plugins.Plugin import PluginDescriptor" "from Screens.MessageBox import MessageBox" "def _open_bs(session, **kwargs):" "    for mod, cls in ((\"Plugins.SystemPlugins.Blindscan.plugin\", \"Blindscan\"), (\"Plugins.Extensions.FeedsFinder.plugin\", \"FeedsFinder\")):" "        try:" "            m = __import__(mod, fromlist=[cls])" "            session.open(getattr(m, cls))" "            return" "        except Exception:" "            pass" "    session.open(MessageBox, \"SkyBlueBlindScan: Blindscan tuner module not loaded for this tuner.\", MessageBox.TYPE_INFO, timeout=5)" "def Plugins(**kwargs):" "    return [PluginDescriptor(name=\"SkyBlueBlindScan\", description=\"SkyBlue BlindScan & Sat Feed Finder\", where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU], fnc=_open_bs)]" > "$SB/plugin.py"; echo "[mizou1984] SkyBlueBlindScan installed cleanly!"'
      PLUGIN_NAME="SkyBlue Scan (SkyBlueBlindScan & Feed Finder)"
      ;;
    "neoboot-gutosie")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/gutosie/neoboot/master/iNB.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/gutosie/neoboot/master/iNB.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot Official (gutosie Master Live)"
      ;;
    "neoboot-965-elsafty")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/neoboot_v9.65/main/iNB_9.65_mod-elsafty.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/neoboot_v9.65/main/iNB_9.65_mod-elsafty.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.65 (Mod ElSafty Edition)"
      ;;
    "neoboot-962")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.62.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.62.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.62 (ElieSat Stable)"
      ;;
    "neoboot-960")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.60.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.60.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.60 (Classic Stable)"
      ;;
    "neoboot-958")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.58-r3.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.58-r3.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.58-r3 (Legacy Py2 / Py3)"
      ;;
    "neoboot-e2turk")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-e2turk.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-e2turk.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot E2Turk Mod Edition"
      ;;
    "neoboot-lea")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-lea.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-lea.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot LEA Special Edition"
      ;;
    "barryallen-emil")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/barryallen/barryallen.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/barryallen/barryallen.sh -O - | /bin/sh'
      PLUGIN_NAME="BarryAllen MultiBoot (Universal EmilNabil Edition)"
      ;;
    "super-backup-images")
      API_URL=""
      CMD_OPKG='rm -f /tmp/SuperBackupImages.tar.gz && (wget --no-check-certificate -q -O /tmp/SuperBackupImages.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.tar.gz || curl -fsSLk -o /tmp/SuperBackupImages.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.tar.gz) && tar -xzf /tmp/SuperBackupImages.tar.gz -C / && rm -f /tmp/SuperBackupImages.tar.gz && echo "[mizou1984] SuperBackupImages installed!"'
      CMD_DPKG='rm -f /tmp/SuperBackupImages.tar.gz && (wget --no-check-certificate -q -O /tmp/SuperBackupImages.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.tar.gz || curl -fsSLk -o /tmp/SuperBackupImages.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.tar.gz) && tar -xzf /tmp/SuperBackupImages.tar.gz -C / && rm -f /tmp/SuperBackupImages.tar.gz && echo "[mizou1984] SuperBackupImages installed!"'
      PLUGIN_NAME="[Ready Backups Hub] SuperBackupImages (All Images)"
      ;;
    "backup-ready-openatv-76")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] OpenATV 7.6 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-openatv-751")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.5.1.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.5.1.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] OpenATV 7.5.1 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-egami-11")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/egami-11/backup.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/egami-11/backup.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] EGAMI 11.0 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-pure2-74")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/pure-7.4/backup.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/pure-7.4/backup.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] PurE2 7.4 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-openatv-settings")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/openatv/openatv-7.5-settings.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/openatv/openatv-7.5-settings.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] OpenATV 7.5 Complete Settings & Tweaks Pack"
      ;;
    "backup-jakitaki-pack-hub")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh'
      PLUGIN_NAME="[JAKITAKI Backup] Full Tested Image Pack (OpenATV / OpenBH / OpenPLi / PurE2)"
      ;;
    "backup-jakitaki-openatv-openbh")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh'
      PLUGIN_NAME="[JAKITAKI Edition] OpenATV / OpenBH Ready Multimedia & ICam Pack"
      ;;
    "backup-pavel-ciefp-hub")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="[Pavel Čief Backup] Ciefp Complete Settings, Plugins & MultiSat Pack"
      ;;
    "backup-pavel-ciefp-openpli-atv")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="[Pavel Čief Edition] Ciefp OpenPLi / OpenATV Ready Setup & OSCam Pack"
      ;;
    "hbbtv-enigma2")
      API_URL=""
      CMD_OPKG='opkg update && (opkg install enigma2-plugin-extensions-hbbtv-webkit || opkg install enigma2-plugin-extensions-hbbtv || opkg install enigma2-plugin-extensions-openhbbtvbrowser)'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-extensions-hbbtv'
      PLUGIN_NAME="HbbTV Browser & Interactive TV (WebKit / OpenHbbTV)"
      ;;
    "hasbahca-iptv")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/hasbahca/hasbahca.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/hasbahca/hasbahca.sh -O - | /bin/sh'
      PLUGIN_NAME="HasBahCa IPTV (Live Channels & VOD Updater)"
      ;;
    "acherone-script")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/acherone/acherone.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/acherone/acherone.sh -O - | /bin/sh'
      PLUGIN_NAME="Acherone Script (Acherone Multi-Tool Script)"
      ;;
    "luka-fhd-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukaatv/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukaatv/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Luka-FHD Skin (OpenATV / EGAMI / PurE2 / OpenSPA)"
      ;;
    "luka-fhd-pli-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukapli/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukapli/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Luka-FHD Skin (OpenPLi / OpenBH Edition)"
      ;;
    "maxy-pro-fhd-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/maxyatv/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/maxyatv/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Maxy Pro FHD Skin (OpenATV / EGAMI / PurE2)"
      ;;
    "maxy-pro-fhd-pli-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/maxy-fhd/maxy-fhd-pli.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/maxy-fhd/maxy-fhd-pli.sh -O - | /bin/sh'
      PLUGIN_NAME="Maxy Pro FHD Skin (OpenPLi / OpenBH Edition)"
      ;;
    "e2-biss-key-editor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2Bisskeyseditor/e2Bisskeyseditor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2Bisskeyseditor/e2Bisskeyseditor.sh -O - | /bin/sh'
      PLUGIN_NAME="E2BissKeyEditor (BISS Key Editor)"
      ;;
    "biss-feed-auto-key")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bissfeedautokey/bissfeedautokey.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bissfeedautokey/bissfeedautokey.sh -O - | /bin/sh'
      PLUGIN_NAME="BissFeedAutoKey (Automatic BISS Feed Finder)"
      ;;
    "eschcolor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ESChColor (Channel Coloring Plugin)"
      ;;
    "es-iptv-player")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/estalker/estalker.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/estalker/estalker.sh -O - | /bin/sh'
      PLUGIN_NAME="ES IPTV Player (EStalker / ElieSat IPTV)"
      ;;
    "live-score")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/livematch/livematch.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/livematch/livematch.sh -O - | /bin/sh'
      PLUGIN_NAME="Live Score (LiveMatch Football Results)"
      ;;
    "softcam-key-updater")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh'
      PLUGIN_NAME="SoftCam.Key Auto Updater (MOHAMED_OS Universal)"
      ;;
    "pulse-softcam-updater")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pulsesoftcamupdater/pulsesoftcamupdater.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pulsesoftcamupdater/pulsesoftcamupdater.sh -O - | /bin/sh'
      PLUGIN_NAME="Pulse SoftCam Key Updater (Plugin GUI)"
      ;;
    "plugins-panel-lululla")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh'
      PLUGIN_NAME="Plugins Panel by Lululla"
      ;;
    "image-teamblue")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse TeamBlue 7.6 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse TeamBlue 7.6 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="TeamBlue 7.6 (GigaBlue Official Live)"
      ;;
    "image-satdreamgr")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse SatDreamGR 8 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse SatDreamGR 8 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="SatDreamGR 8 (OpenPLi-Core Official Live)"
      ;;
    "image-dreamelite")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Dream-Elite 7.1 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Dream-Elite 7.1 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Dream-Elite 7.1 / DEP (Dreambox Official Live)"
      ;;
    "ciefp-sfiles")
      API_URL="https://api.github.com/repos/ciefp/CiefpSfiles/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSfiles/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSfiles/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSfiles (Stalker / Ministra IPTV Player)"
      ;;
    "ciefp-xfiles")
      API_URL="https://api.github.com/repos/ciefp/CiefpXfiles/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpXfiles/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpXfiles/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpXfiles (Xtream Codes IPTV Player)"
      ;;
    "magic-panel-max")
      API_URL="https://api.github.com/repos/Ham-ahmed/M15/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/M15/refs/heads/main/MagicPanelMax-install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/M15/refs/heads/main/MagicPanelMax-install.sh -O - | /bin/sh'
      PLUGIN_NAME="MagicPanelMax (Hamdy Ahmed v15.3)"
      ;;
    "ciefpsettings-panel")
      API_URL="https://api.github.com/repos/ciefp/CiefpsettingsPanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpsettingsPanel v7.4 (Channels & Panel)"
      ;;
    "ciefp-e2editor")
      API_URL="https://api.github.com/repos/ciefp/CiefpE2editor/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpE2editor/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpE2editor/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpE2editor (Bouquet & Channel Editor)"
      ;;
    "es-iptvplayer-e2i")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      PLUGIN_NAME="ES-IPTVPlayer (ElieSat E2iPlayer Edition)"
      ;;
    "es-translator")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aitranslate/aitranslate.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aitranslate/aitranslate.sh -O - | /bin/sh'
      PLUGIN_NAME="ES-Translator (ElieSat AiTranslateS)"
      ;;
    "es-my-translator")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mytranslator/mytranslator.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mytranslator/mytranslator.sh -O - | /bin/sh'
      PLUGIN_NAME="MyTranslator (ElieSat Subtitle Translator)"
      ;;
    "channel-lingo")
      API_URL="https://api.github.com/repos/Saiedf/ChannelLingo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/ChannelLingo/main/Release/UNIVERSAL/installer_ChannelLingo_auto.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/ChannelLingo/main/Release/UNIVERSAL/installer_ChannelLingo_auto.sh -O - | /bin/sh'
      PLUGIN_NAME="ChannelLingo (IET5 Live Whisper AI Translator)"
      ;;
    "channel-tint")
      API_URL="https://api.github.com/repos/Ham-ahmed/3011/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/3011/main/Channel_Tint.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/3011/main/Channel_Tint.sh -O - | /bin/sh'
      PLUGIN_NAME="ChannelTint (Channel Colorizer Pro)"
      ;;
    "enigma-prayer")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/enigmaprayer.ipk && (wget -q --no-check-certificate -O /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk" || curl -fsSLk -o /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/enigmaprayer.ipk && rm -f /tmp/enigmaprayer.ipk'
      CMD_DPKG='rm -f /tmp/enigmaprayer.ipk && (wget -q --no-check-certificate -O /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk" || curl -fsSLk -o /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk") && (dpkg -i --force-overwrite /tmp/enigmaprayer.ipk || (mkdir -p /tmp/ep_ext && cd /tmp/ep_ext && ar x /tmp/enigmaprayer.ipk && tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null)) && rm -rf /tmp/enigmaprayer.ipk /tmp/ep_ext'
      PLUGIN_NAME="Enigma Prayer (مواقيت الصلاة والأذان والقبلة)"
      ;;
    "enigma-translate")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/enigmatranslate.ipk && (wget -q --no-check-certificate -O /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk" || curl -fsSLk -o /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/enigmatranslate.ipk && rm -f /tmp/enigmatranslate.ipk'
      CMD_DPKG='rm -f /tmp/enigmatranslate.ipk && (wget -q --no-check-certificate -O /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk" || curl -fsSLk -o /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk") && (mkdir -p /tmp/et_ext && cd /tmp/et_ext && ar x /tmp/enigmatranslate.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null)) && rm -rf /tmp/enigmatranslate.ipk /tmp/et_ext'
      PLUGIN_NAME="Enigma Translate (Live AI & DVB Arabic Translator)"
      ;;
    "enigma-tube")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='PY=$(python3 -c '\''import sys; print("%d.%d" % (sys.version_info[0], sys.version_info[1]))'\'' 2>/dev/null || echo "3.12"); case "$(uname -m)" in aarch64|arm64) ARCH="aarch64";; mips*) ARCH="mipsel";; *) ARCH="arm";; esac; URL="https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/e2tube/v2.30.0/python${PY}/${ARCH}/enigma2-plugin-extensions-e2tube_2.30.0_${ARCH}_py${PY}.ipk"; echo "[EnigmaTube] Detected Python $PY | Arch $ARCH"; rm -f /tmp/e2tube.ipk && (wget -q --no-check-certificate -O /tmp/e2tube.ipk "$URL" || curl -fsSLk -o /tmp/e2tube.ipk "$URL") && opkg install --force-overwrite --force-reinstall /tmp/e2tube.ipk && rm -f /tmp/e2tube.ipk'
      CMD_DPKG='PY=$(python3 -c '\''import sys; print("%d.%d" % (sys.version_info[0], sys.version_info[1]))'\'' 2>/dev/null || echo "3.12"); case "$(uname -m)" in aarch64|arm64) ARCH="aarch64";; mips*) ARCH="mipsel";; *) ARCH="arm";; esac; URL="https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/e2tube/v2.30.0/python${PY}/${ARCH}/enigma2-plugin-extensions-e2tube_2.30.0_${ARCH}_py${PY}.ipk"; echo "[EnigmaTube] Detected Python $PY | Arch $ARCH"; rm -f /tmp/e2tube.ipk && (wget -q --no-check-certificate -O /tmp/e2tube.ipk "$URL" || curl -fsSLk -o /tmp/e2tube.ipk "$URL") && mkdir -p /tmp/e2t_ext && cd /tmp/e2t_ext && ar x /tmp/e2tube.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null) && rm -rf /tmp/e2tube.ipk /tmp/e2t_ext'
      PLUGIN_NAME="EnigmaTube (e2tube v2.30.0 Free 4K YouTube)"
      ;;
    "obsidian-fhd-skin")
      API_URL="https://api.github.com/repos/dali44g/Obsidian-FHD/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/dali44g/Obsidian-FHD/main/install.sh -O - | sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/dali44g/Obsidian-FHD/main/install.sh -O - | sh'
      PLUGIN_NAME="Obsidian-FHD Skin (1080p OLED Dark Telemetry)"
      ;;
    "simply-sports")
      API_URL="https://api.github.com/repos/Ahmed-Mohammed-Abbas/SimplySports/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysports/7.4/simplysports_7.4.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysports/7.4/simplysports_7.4.sh -O - | /bin/sh'
      PLUGIN_NAME="SimplySports v7.4 (Live Matches, Arena & AI Commentary)"
      ;;
    "simply-sports-bar")
      API_URL=""
      CMD_OPKG='rm -f /tmp/simplysportsbar.ipk && (wget -q --no-check-certificate -O /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk" || curl -fsSLk -o /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/simplysportsbar.ipk && rm -f /tmp/simplysportsbar.ipk'
      CMD_DPKG='rm -f /tmp/simplysportsbar.ipk && (wget -q --no-check-certificate -O /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk" || curl -fsSLk -o /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk") && mkdir -p /tmp/ssb_ext && cd /tmp/ssb_ext && ar x /tmp/simplysportsbar.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null) && rm -rf /tmp/simplysportsbar.ipk /tmp/ssb_ext'
      PLUGIN_NAME="SimplySportsBar (Live Football Ticker Over TV)"
      ;;
    "simply-scores")
      API_URL="https://api.github.com/repos/Ahmed-Mohammed-Abbas/SimplyScores/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmed-Mohammed-Abbas/SimplyScores/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmed-Mohammed-Abbas/SimplyScores/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="SimplyScores (TikTok Goal Highlights & Live Scores)"
      ;;
    "simply-cams")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplycams/1.0/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplycams/1.0/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="SimplyCams (Multi-Emu & Server Config Manager)"
      ;;
    "ultra-stalker")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/k3bora/9.2.2/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/k3bora/9.2.2/install.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraStalker v9.2.2 (Advanced Stalker & VOD Player)"
      ;;
    "global-translate-pro")
      API_URL="https://api.github.com/repos/Ham-ahmed/Globalp/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/Globalp/main/GlobalTranslatePro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/Globalp/main/GlobalTranslatePro.sh -O - | /bin/sh'
      PLUGIN_NAME="GlobalTranslatePro v5.2 (AI & Multi-Engine Translator)"
      ;;
    "live-channel-posters")
      API_URL="https://api.github.com/repos/Ham-ahmed/LCP/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/LCP/main/LiveChannelPosters.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/LCP/main/LiveChannelPosters.sh -O - | /bin/sh'
      PLUGIN_NAME="LiveChannelPosters (Real-Time Program Posters)"
      ;;
    "sub-extractor-lite")
      API_URL="https://api.github.com/repos/Arian7s/SubExtractorLite/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Arian7s/SubExtractorLite/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Arian7s/SubExtractorLite/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="SubExtractorLite v2.5.1 (DVB & Media Sub Extractor)"
      ;;
    "my-hits")
      API_URL="https://api.github.com/repos/popking159/myhits/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/myhits/refs/heads/main/myinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/myhits/refs/heads/main/myinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="MyHits (Music, Video Hits & Radio Player)"
      ;;
    "open-cam-view")
      API_URL="https://api.github.com/repos/OliOli2013/OpenCamView-Plugin/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/OpenCamView-Plugin/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/OpenCamView-Plugin/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="OpenCamView v2.0.3 (IP Cameras RTSP/ONVIF Viewer)"
      ;;
    "ciefp-satellite-analyzer")
      API_URL="https://api.github.com/repos/ciefp/CiefpSatelliteAnalyzer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSatelliteAnalyzer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSatelliteAnalyzer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSatelliteAnalyzer v1.8 (Satellites & lamedb Analyzer)"
      ;;
    "ciefp-tmdb-search")
      API_URL="https://api.github.com/repos/ciefp/CiefpTMDBSearch/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpTMDBSearch/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpTMDBSearch/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpTMDBSearch v3.0 (Movies, Series & Cast Lookup)"
      ;;
    "ciefp-vibes")
      API_URL="https://api.github.com/repos/ciefp/CiefpVibes/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVibes/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVibes/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpVibes v2.9 (Web Radio, Music & Video Streams)"
      ;;
    "ciefp-youtube")
      API_URL="https://api.github.com/repos/ciefp/CiefpYouTube/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpYouTube/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpYouTube/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpYouTube v2.9 (Clean YouTube Player & Playlists)"
      ;;
    "ciefp-channel-history")
      API_URL="https://api.github.com/repos/ciefp/CiefpChannelHistory/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpChannelHistory/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpChannelHistory/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpChannelHistory v1.2 (Quick Recall & History)"
      ;;
    "ciefp-rotten-tomatoes")
      API_URL="https://api.github.com/repos/ciefp/CiefpRottenTomatoes/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpRottenTomatoes/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpRottenTomatoes/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpRottenTomatoes v1.5 (Movies Ratings & Reviews)"
      ;;
    "ciefp-kingsat")
      API_URL="https://api.github.com/repos/ciefp/CiefpKingSat/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpKingSat/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpKingSat/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpKingSat v2.2 (Live KingOfSat Feeds & Updates)"
      ;;
    "ciefp-srt-player")
      API_URL="https://api.github.com/repos/ciefp/CiefpSRTplayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSRTplayer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSRTplayer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSRTplayer v1.2 (External SRT Subtitle Overlay)"
      ;;
    "ciefp-video-player")
      API_URL="https://api.github.com/repos/ciefp/CiefpVideoPlayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVideoPlayer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVideoPlayer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpVideoPlayer v1.9 (Local & Network Media Player)"
      ;;
    "ciefp-easy-setup")
      API_URL="https://api.github.com/repos/ciefp/CiefpEasySetup/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpEasySetup/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpEasySetup/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpEasySetup v3.4 (One-Click Receiver Configurator)"
      ;;
    "ciefp-bootlogo")
      API_URL="https://api.github.com/repos/ciefp/CiefpBootlogo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpBootlogo/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpBootlogo/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpBootlogo (4K Bootlogo Switcher & Gallery)"
      ;;
    "ciefp-signal-info")
      API_URL="https://api.github.com/repos/ciefp/CiefpSignalInfo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSignalInfo/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSignalInfo/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSignalInfo (Precision SNR/AGC/BER Meter)"
      ;;
    "image-openvision")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse OpenVision directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse OpenVision directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="OpenVision 13.1 / 12.2 (Live — 300+ Boxes)"
      ;;
    "image-novaler")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Novaler OS directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Novaler OS directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Novaler OS & 4K Multi-Image Hub (Live Builds & Backups)"
      ;;
    "image-newnigma2")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Newnigma2 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Newnigma2 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Newnigma2 Weekly OE2.5 / OE2.6 (Dreambox Live)"
      ;;
    "image-areadeltasat")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse AreaDeltaSat directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse AreaDeltaSat directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="AreaDeltaSat 10.3 (Live Multi-Box ZIP)"
      ;;
    "image-corvoboys")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse CorvoBoys directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse CorvoBoys directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="CorvoBoys 08 & Tested Backups (Live)"
      ;;
    "image-nonsolosat")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse NonSoloSat directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse NonSoloSat directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="NonSoloSat 33 Py3 & Backups (Live)"
      ;;
    "image-cobralibero")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse CobraLiberoSat directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse CobraLiberoSat directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="CobraLiberoSat 9.0 & Backups (Live)"
      ;;
    "image-satlodge")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse SatLodge 9.0 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse SatLodge 9.0 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="SatLodge 9.0 Team Image (Live)"
      ;;
    "image-defineos")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Define OS directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Define OS directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Define OS / Gazal / Densy Linux (Dual-OS Live)"
      ;;
    "image-neutrino")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Neutrino Tangos directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Neutrino Tangos directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Neutrino / Tangos Linux TV OS (Live)"
      ;;
    "skybluestore-elfatlawi")
      API_URL=""
      CMD_OPKG='rm -f /tmp/skybluestore.ipk && SB_URL=$( (wget -qO- --no-check-certificate https://updates.skyblue1.us/e2/store-latest.json || curl -fsSLk https://updates.skyblue1.us/e2/store-latest.json) | grep -oE "https://[^\"[:space:]]+\.ipk" | head -n 1 ); [ -z "$SB_URL" ] && SB_URL="https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skybluestore_0.9.10_all.ipk"; echo "[mizou1984] Fetching $SB_URL"; (wget --no-check-certificate -q -O /tmp/skybluestore.ipk "$SB_URL" || curl -fsSLk -o /tmp/skybluestore.ipk "$SB_URL") && opkg install --force-overwrite --force-reinstall /tmp/skybluestore.ipk && rm -f /tmp/skybluestore.ipk'
      CMD_DPKG='echo "[mizou1984] Sky Blue Store requires Python 3 (python3-core) and OE2.0 (opkg). Official portal: https://updates.skyblue1.us/" && exit 1'
      PLUGIN_NAME="Sky Blue Store v0.9.10 (محمد الفتلاوي)"
      ;;
    "mohamed-store")
      API_URL="https://api.github.com/repos/tarek1902/MohamedStore/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/MohamedStore/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/MohamedStore/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="Mohamed Store (Tarek-panel)"
      ;;
    "emil-remove-panel")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilRemovePackage/EmilRemovePackage.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilRemovePackage/EmilRemovePackage.sh -O - | /bin/sh'
      PLUGIN_NAME="Emil Remove Panel"
      ;;
    "emil-panel-pro")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/emilpanel.tar.gz && (wget --no-check-certificate -q -O /tmp/emilpanel.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.tar.gz || curl -fsSLk -o /tmp/emilpanel.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.tar.gz) && tar -xzf /tmp/emilpanel.tar.gz -C / && rm -f /tmp/emilpanel.tar.gz && echo "[mizou1984] Emil Panel v1.6 installed!"'
      CMD_DPKG='rm -f /tmp/emilpanel.tar.gz && (wget --no-check-certificate -q -O /tmp/emilpanel.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.tar.gz || curl -fsSLk -o /tmp/emilpanel.tar.gz https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.tar.gz) && tar -xzf /tmp/emilpanel.tar.gz -C / && rm -f /tmp/emilpanel.tar.gz && echo "[mizou1984] Emil Panel v1.6 installed!"'
      PLUGIN_NAME="Emil Panel Pro (v1.6)"
      ;;
    "mizou-screenshot")
      API_URL="https://api.github.com/repos/mizouh1984/MizouScreenShot-Enigma2/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/MizouScreenShot-Enigma2/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/MizouScreenShot-Enigma2/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="MizouScreenShot v1.0.5 (Enigma2)"
      ;;
    "alternative-softcam-manager")
      API_URL="https://api.github.com/repos/Saiedf/alternativesoftcammanager/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/alternativesoftcammanager/main/installer_alternativesoftcammanager_auto.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/alternativesoftcammanager/main/installer_alternativesoftcammanager_auto.sh -O - | /bin/sh'
      PLUGIN_NAME="Alternative SoftCam Manager"
      ;;
    "azkar-almuslim")
      API_URL="https://api.github.com/repos/emil237/plugins/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/azkar.tar.gz && (wget -q "--no-check-certificate" -O /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz || curl -fsSLk -o /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz) && tar -xzf /tmp/azkar.tar.gz -C / && rm -f /tmp/azkar.tar.gz'
      CMD_DPKG='rm -f /tmp/azkar.tar.gz && (wget -q "--no-check-certificate" -O /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz || curl -fsSLk -o /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz) && tar -xzf /tmp/azkar.tar.gz -C / && rm -f /tmp/azkar.tar.gz'
      PLUGIN_NAME="إذكار المسلم (Azkar AlMuslim)"
      ;;
    "hisn-almuslim")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/hisnmuslim/hisnmuslim.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/hisnmuslim/hisnmuslim.sh -O - | /bin/sh'
      PLUGIN_NAME="حصن المسلم (Hisn AlMuslim)"
      ;;
    "ipaudiopro-tarek")
      API_URL="https://api.github.com/repos/tarek1902/IPAudioPro/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/IPAudioPro/main/IPAudioPro-v2.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/IPAudioPro/main/IPAudioPro-v2.0.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro v2.0 (Tarek Edition)"
      ;;
    "ipaudiopro-zkhadiri")
      API_URL="https://api.github.com/repos/zKhadiri/IPAudioPro-Releases-/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro Official (zKhadiri Releases)"
      ;;
    "ipaudiopro-meggi")
      API_URL="https://api.github.com/repos/meggi444/IPAudioPro-Releases-/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/meggi444/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/meggi444/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro Universal (Meggi444)"
      ;;
    "supcam-oscam-11991")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/supcam--oscam_11991-r802.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/supcam--oscam_11991-r802.sh -O - | /bin/sh'
      PLUGIN_NAME="SupCam + OSCam 11991-r802 (Ham-ahmed)"
      ;;
    "supcam-oscam-11725")
      API_URL=""
      CMD_OPKG='rm -f /tmp/supcam.ipk && (wget -q "--no-check-certificate" -O /tmp/supcam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.ipk || curl -fsSLk -o /tmp/supcam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/supcam.ipk && rm -f /tmp/supcam.ipk'
      CMD_DPKG='rm -rf /tmp/supcam_d && mkdir -p /tmp/supcam_d && (wget -q "--no-check-certificate" -O /tmp/supcam_d/s.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.ipk || curl -fsSLk -o /tmp/supcam_d/s.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.ipk) && (cd /tmp/supcam_d && ar -x s.ipk && (tar -xzf data.tar.gz -C / 2>/dev/null || tar -xf data.tar.* -C /)) && rm -rf /tmp/supcam_d && echo "[mizou1984] SupCam 11725 installed!"'
      PLUGIN_NAME="SupCam + OSCam 11725-r798 (Emil IPK)"
      ;;
    "supcam-ncam-mohamed")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="SupCam + NCam Universal (MOHAMED_OS)"
      ;;
    "ultracam-oscam-11991")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/ultracam--oscam_11991-r802.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/ultracam--oscam_11991-r802.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraCam + OSCam 11991-r802 (Ham-ahmed)"
      ;;
    "ultracam-classic-ipk")
      API_URL=""
      CMD_OPKG='rm -f /tmp/ultracam.ipk && (wget -q "--no-check-certificate" -O /tmp/ultracam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.ipk || curl -fsSLk -o /tmp/ultracam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/ultracam.ipk && rm -f /tmp/ultracam.ipk'
      CMD_DPKG='rm -rf /tmp/ultracam_d && mkdir -p /tmp/ultracam_d && (wget -q "--no-check-certificate" -O /tmp/ultracam_d/u.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.ipk || curl -fsSLk -o /tmp/ultracam_d/u.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.ipk) && (cd /tmp/ultracam_d && ar -x u.ipk && (tar -xzf data.tar.gz -C / 2>/dev/null || tar -xf data.tar.* -C /)) && rm -rf /tmp/ultracam_d && echo "[mizou1984] UltraCam 1.0 installed!"'
      PLUGIN_NAME="UltraCam v1.0 Official Package (IPK/DEB)"
      ;;
    "ultracam-ncam-mohamed")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam-ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam-ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraCam + NCam Universal (MOHAMED_OS)"
      ;;
    "powercam-oscam-11991")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/powercam-oscam_11991-emu-r802.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/powercam-oscam_11991-emu-r802.sh -O - | /bin/sh'
      PLUGIN_NAME="PowerCam + OSCam 11991-emu-r802 (Ham-ahmed)"
      ;;
    "powercam-30-ipk")
      API_URL=""
      CMD_OPKG='rm -f /tmp/powercam.ipk && wget -q "--no-check-certificate" -O /tmp/powercam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-powercam_3.0_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/powercam.ipk && rm -f /tmp/powercam.ipk'
      CMD_DPKG='rm -f /tmp/powercam.deb && wget -q "--no-check-certificate" -O /tmp/powercam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-powercam_3.0_all.deb && dpkg -i --force-overwrite /tmp/powercam.deb && apt-get -f install -y && rm -f /tmp/powercam.deb'
      PLUGIN_NAME="PowerCam v3.0 Official Package (IPK/DEB)"
      ;;
    "powercam-ncam-mohamed")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam-ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam-ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="PowerCam + NCam Universal (MOHAMED_OS)"
      ;;
    "tivimate-e2")
      API_URL="https://api.github.com/repos/opesboy/TiviMateE2/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/opesboy/TiviMateE2/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/opesboy/TiviMateE2/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="TiviMateE2 Player v1.0.51"
      ;;
    "tivimate-manager")
      API_URL="https://api.github.com/repos/opesboy/TiviMateManager/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/opesboy/TiviMateManager/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/opesboy/TiviMateManager/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="TiviMate Manager (Companion E2)"
      ;;
    "gtplayer-v130")
      API_URL="https://api.github.com/repos/VicTuS59/GT-IPTV-Player-Pro/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/gtplayer.ipk && (wget --no-check-certificate -q -O /tmp/gtplayer.ipk https://github.com/VicTuS59/GT-IPTV-Player-Pro/releases/download/v2.0.1-r0/enigma2-plugin-extensions-gtiptvplayerpro_2.0.1-r0_all.ipk || curl -fsSLk -o /tmp/gtplayer.ipk https://github.com/VicTuS59/GT-IPTV-Player-Pro/releases/download/v2.0.1-r0/enigma2-plugin-extensions-gtiptvplayerpro_2.0.1-r0_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/gtplayer.ipk && rm -f /tmp/gtplayer.ipk'
      CMD_DPKG='rm -rf /tmp/gt201_d && mkdir -p /tmp/gt201_d && (wget --no-check-certificate -q -O /tmp/gt201_d/gt.ipk https://github.com/VicTuS59/GT-IPTV-Player-Pro/releases/download/v2.0.1-r0/enigma2-plugin-extensions-gtiptvplayerpro_2.0.1-r0_all.ipk || curl -fsSLk -o /tmp/gt201_d/gt.ipk https://github.com/VicTuS59/GT-IPTV-Player-Pro/releases/download/v2.0.1-r0/enigma2-plugin-extensions-gtiptvplayerpro_2.0.1-r0_all.ipk) && (cd /tmp/gt201_d && ar -x gt.ipk && tar -xzf data.tar.gz -C /) && rm -rf /tmp/gt201_d && echo "[mizou1984] GTPlayer v2.0.1-r0 installed!"'
      PLUGIN_NAME="GTPlayer v2.0.1-r0 (GT IPTV Player Pro)"
      ;;
    "tv-garden")
      API_URL="https://api.github.com/repos/OwnerPlugins/TVGarden/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OwnerPlugins/TVGarden/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OwnerPlugins/TVGarden/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="TV Garden v3.0 (World Live TV)"
      ;;
    "tsmedia-e2")
      API_URL="https://api.github.com/repos/emil237/plugins/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/tsmedia_all.ipk && (wget -q "--no-check-certificate" -O /tmp/tsmedia_all.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk || curl -fsSLk -o /tmp/tsmedia_all.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/tsmedia_all.ipk && rm -f /tmp/tsmedia_all.ipk'
      CMD_DPKG='rm -rf /tmp/tsmedia_unpack && mkdir -p /tmp/tsmedia_unpack && (wget -q "--no-check-certificate" -O /tmp/tsmedia_unpack/p.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk || curl -fsSLk -o /tmp/tsmedia_unpack/p.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk) && (cd /tmp/tsmedia_unpack && ar -x p.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/tsmedia_unpack'
      PLUGIN_NAME="TSmedia Media Center (All Images)"
      ;;
    "e2kodi")
      API_URL=""
      CMD_OPKG='python3 -c "import re,urllib.request,os,subprocess; tx=urllib.request.urlopen('\''https://j00zek.github.io/eeRepo/Packages'\'',timeout=15).read().decode('\''utf-8'\'','\''ignore'\''); iv=open('\''/etc/image-version'\'').read().lower() if os.path.exists('\''/etc/image-version'\'') else '\'''\''; import sys; pv=sys.version_info; k='\''openpli-scarthgap'\'' if '\''openpli'\'' in iv else ('\''atv8-py314'\'' if (pv[0]==3 and pv[1]>=14) or '\''8.0'\'' in iv else ('\''atv76-hyperionx2'\'' if '\''7.6'\'' in iv or '\''hyperion'\'' in iv else '\''atv751-atv74'\'')); m=re.search(r'\''Filename:\\s*(enigma2-plugin-extensions--j00zeks-e2kodi-'\''+k+r'\''_[^\\s]+\\.ipk)'\'',tx); fn=m.group(1) if m else re.search(r'\''Filename:\\s*(enigma2-plugin-extensions--j00zeks-e2kodi-[^\\s]+\\.ipk)'\'',tx).group(1); url='\''https://j00zek.github.io/eeRepo/'\''+fn; print('\''[mizou1984] Downloading:'\'',url); urllib.request.urlretrieve(url,'\''/tmp/e2kodi.ipk'\''); rc=subprocess.call(['\''opkg'\'','\''install'\'','\''--force-overwrite'\'','\''/tmp/e2kodi.ipk'\'']); os.remove('\''/tmp/e2kodi.ipk'\''); sys.exit(rc)"'
      CMD_DPKG='echo "[mizou1984] E2Kodi eeRepo packages require an opkg Python 3 image (OpenATV / OpenPLi / Hyperion)." && exit 1'
      PLUGIN_NAME="E2Kodi Media Player (j00zek eeRepo)"
      ;;
    "e2iplayer-mohamed19os")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Install_E2I/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/MOHAMED19OS/Install_E2I/main/online-setup.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/MOHAMED19OS/Install_E2I/main/online-setup.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (MOHAMED19OS Official)"
      ;;
    "e2iplayer-oe-mirrors")
      API_URL="https://api.github.com/repos/oe-mirrors/e2iplayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/oe-mirrors/e2iplayer/python3/e2iplayer_install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/oe-mirrors/e2iplayer/python3/e2iplayer_install.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (OE-Mirrors Python 3)"
      ;;
    "e2iplayer-biko73")
      API_URL="https://api.github.com/repos/biko-73/E2IPlayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/biko-73/E2IPlayer/main/installer_E2.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/biko-73/E2IPlayer/main/installer_E2.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (Biko-73 Edition)"
      ;;
    "e2iplayer-zadmario")
      API_URL="https://gitlab.com/api/v4/projects/zadmario%2Fe2iplayer/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/zadmario/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/zadmario/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (ZadMario Official)"
      ;;
    "e2iplayer-maxbambi")
      API_URL="https://gitlab.com/api/v4/projects/maxbambi%2Fe2iplayer/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/maxbambi/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/maxbambi/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (MaxBambi Edition)"
      ;;
    "e2iplayer-angelheart")
      API_URL="https://api.github.com/repos/angelheart150/My_e2iplayer_hosts/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/angelheart150/My_e2iplayer_hosts/raw/main/install-e2iplayer-update-hosts.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/angelheart150/My_e2iplayer_hosts/raw/main/install-e2iplayer-update-hosts.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (AngelHeart Arabic Hosts)"
      ;;
    "e2iplayer-emil237")
      API_URL="https://api.github.com/repos/emil237/iptvplayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/iptvplayer/main/iptvinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/iptvplayer/main/iptvinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer / IPTVPlayer (Emil237)"
      ;;
    "e2iplayer-eliesat-oem")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer-oem/e2iplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer-oem/e2iplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (ElieSat OEM Edition)"
      ;;
    "cineview-fhd")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/skin-cineview/CineView.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/skin-cineview/CineView.sh -O - | /bin/sh'
      PLUGIN_NAME="CinemaView FHD (CineView MLA)"
      ;;
    "red-knight-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/red-knight-fhd/red-knight-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/red-knight-fhd/red-knight-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Red Knight FHD"
      ;;
    "artemis-fhd-eliesat")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/artemis/artemis.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/artemis/artemis.sh -O - | /bin/sh'
      PLUGIN_NAME="Artemis FHD v6.3 (ElieSat Universal)"
      ;;
    "artemis-fhd-dragon")
      API_URL="https://api.github.com/repos/emil237/skins-openatv/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/skins-openatv/main/skins-artemis-mod-dragon_8.5.poster.backdrop.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/skins-openatv/main/skins-artemis-mod-dragon_8.5.poster.backdrop.sh -O - | /bin/sh'
      PLUGIN_NAME="Artemis FHD Mod Dragon v8.5"
      ;;
    "artemis-fhd-vuplus7")
      API_URL=""
      CMD_OPKG='rm -f /tmp/artemis_vu7.ipk && wget -q "--no-check-certificate" -O /tmp/artemis_vu7.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/skin-artemis_By-Vuplus7_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/artemis_vu7.ipk && rm -f /tmp/artemis_vu7.ipk'
      CMD_DPKG='rm -rf /tmp/artemis_vu7 && mkdir -p /tmp/artemis_vu7 && wget -q "--no-check-certificate" -O /tmp/artemis_vu7/s.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/skin-artemis_By-Vuplus7_all.ipk && (cd /tmp/artemis_vu7 && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/artemis_vu7'
      PLUGIN_NAME="Artemis FHD (Vuplus7 OpenATV)"
      ;;
    "artemis-fhd-pli")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/pli/artemisfhd-x-mod-h.ahmed-2.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/pli/artemisfhd-x-mod-h.ahmed-2.0.sh -O - | /bin/sh'
      PLUGIN_NAME="Artemis FHD X-Mod H.Ahmed (OpenPLi)"
      ;;
    "mx-live-fhd-ham")
      API_URL="https://api.github.com/repos/Ham-ahmed/mx/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/mx/main/Mxlive.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/mx/main/Mxlive.sh -O - | /bin/sh'
      PLUGIN_NAME="MX Live FHD (Hamdy Ahmed Mod)"
      ;;
    "mx-live-fhd-obh")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/obh/obh-mx-livefhd-2.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/obh/obh-mx-livefhd-2.0.sh -O - | /bin/sh'
      PLUGIN_NAME="MX Live FHD v2.0 (OpenBH)"
      ;;
    "mx-slim-fhd-obh")
      API_URL=""
      CMD_OPKG='rm -f /tmp/mxslim.ipk && wget -q "--no-check-certificate" -O /tmp/mxslim.ipk https://feeds.openbh.net/5.6/sf8008/all/enigma2-plugin-skins-mxslimlinenp_3.0+git529+26cb3cf6+26cb3cf41c-r3.7_all.ipk && opkg install --force-overwrite --force-depends /tmp/mxslim.ipk && rm -f /tmp/mxslim.ipk'
      CMD_DPKG='rm -rf /tmp/mxslim_u && mkdir -p /tmp/mxslim_u && wget -q "--no-check-certificate" -O /tmp/mxslim_u/s.ipk https://feeds.openbh.net/5.6/sf8008/all/enigma2-plugin-skins-mxslimlinenp_3.0+git529+26cb3cf6+26cb3cf41c-r3.7_all.ipk && (cd /tmp/mxslim_u && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/mxslim_u'
      PLUGIN_NAME="MX Slim Line NP v3.0 FHD"
      ;;
    "mx-slim-fhd-ashawky")
      API_URL=""
      CMD_OPKG='rm -f /tmp/mxslim_as.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxslim_as.tar.gz https://gitlab.com/eliesat/skins/-/raw/main/obh/mx-slim-ashawky-1.0.tar.gz && tar -xzf /tmp/mxslim_as.tar.gz -C / && rm -f /tmp/mxslim_as.tar.gz'
      CMD_DPKG='rm -f /tmp/mxslim_as.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxslim_as.tar.gz https://gitlab.com/eliesat/skins/-/raw/main/obh/mx-slim-ashawky-1.0.tar.gz && tar -xzf /tmp/mxslim_as.tar.gz -C / && rm -f /tmp/mxslim_as.tar.gz'
      PLUGIN_NAME="MX Slim FHD (A.Shawky Mod)"
      ;;
    "mx-prio-fhd")
      API_URL="https://api.github.com/repos/emil237/skins-enigma2/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/mxprio.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxprio.tar.gz https://raw.githubusercontent.com/emil237/skins-enigma2/main/oph/Mx-PrioFHD-xtra_mod-HAhmed.tar.gz && tar -xzf /tmp/mxprio.tar.gz -C / && rm -f /tmp/mxprio.tar.gz'
      CMD_DPKG='rm -f /tmp/mxprio.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxprio.tar.gz https://raw.githubusercontent.com/emil237/skins-enigma2/main/oph/Mx-PrioFHD-xtra_mod-HAhmed.tar.gz && tar -xzf /tmp/mxprio.tar.gz -C / && rm -f /tmp/mxprio.tar.gz'
      PLUGIN_NAME="MX Prio FHD (H.Ahmed Xtra Mod)"
      ;;
    "youvix-px-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-px-mod-hamdy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-px-mod-hamdy.sh -O - | /bin/sh'
      PLUGIN_NAME="YouViX PX FHD (Hamdy Mod)"
      ;;
    "youvix-xe-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-xe-mod-hamdy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-xe-mod-hamdy.sh -O - | /bin/sh'
      PLUGIN_NAME="YouViX XE FHD (Hamdy Mod)"
      ;;
    "blackspa-fhd")
      API_URL=""
      CMD_OPKG='ARCH=$(uname -m); if echo "$ARCH" | grep -qiE "mips"; then BASE="https://openspa.webhop.info/feeds/8.6/vuduo2/mips32el"; SFX="mips32el"; else BASE="https://openspa.webhop.info/feeds/8.6/sf8008/cortexa15hf-neon-vfpv4"; SFX="cortexa15hf-neon-vfpv4"; fi; mkdir -p /tmp/bspa && for P in "components-jrlg_1.1+git0+692385a83b-r0_${SFX}.ipk" "openspa-components_1.2+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-extensions-blackspapanel_1.1+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-extensions-spametrixjr_1.1+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-skins-blackspa1080_1.1+git0+692385a83b-r0_${SFX}.ipk"; do wget -q "--no-check-certificate" -O "/tmp/bspa/$P" "$BASE/$P"; done && opkg install --force-overwrite --force-depends --force-architecture /tmp/bspa/*.ipk && rm -rf /tmp/bspa'
      CMD_DPKG='echo "[mizou1984] BlackSPA FHD requires an opkg Enigma2 image (OpenSPA recommended)." && exit 1'
      PLUGIN_NAME="BlackSPA FHD 1080 (OpenSPA Official)"
      ;;
    "openplus-hd-raed")
      API_URL=""
      CMD_OPKG='rm -f /tmp/openplus_raed.ipk && wget -q "--no-check-certificate" -O /tmp/openplus_raed.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/Skin-OpenPlusHD-MOD-By-RAED.ipk && opkg install --force-overwrite --force-depends /tmp/openplus_raed.ipk && rm -f /tmp/openplus_raed.ipk'
      CMD_DPKG='rm -rf /tmp/op_raed && mkdir -p /tmp/op_raed && wget -q "--no-check-certificate" -O /tmp/op_raed/s.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/Skin-OpenPlusHD-MOD-By-RAED.ipk && (cd /tmp/op_raed && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/op_raed'
      PLUGIN_NAME="OpenPlus FHD Mod by RAED"
      ;;
    "openplus-1080-openspa")
      API_URL=""
      CMD_OPKG='ARCH=$(uname -m); if echo "$ARCH" | grep -qiE "mips"; then BASE="https://openspa.webhop.info/feeds/8.6/vuduo2/mips32el"; SFX="mips32el"; else BASE="https://openspa.webhop.info/feeds/8.6/sf8008/cortexa15hf-neon-vfpv4"; SFX="cortexa15hf-neon-vfpv4"; fi; mkdir -p /tmp/op1080 && for P in "components-jrlg_1.1+git0+692385a83b-r0_${SFX}.ipk" "openspa-components_1.2+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-extensions-openplusskinpanel_1.0+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-skins-openplus1080_1.0+git0+692385a83b-r0_${SFX}.ipk"; do wget -q "--no-check-certificate" -O "/tmp/op1080/$P" "$BASE/$P"; done && opkg install --force-overwrite --force-depends --force-architecture /tmp/op1080/*.ipk && rm -rf /tmp/op1080'
      CMD_DPKG='echo "[mizou1984] OpenPlus 1080 requires an opkg Enigma2 image (OpenSPA recommended)." && exit 1'
      PLUGIN_NAME="OpenPlus 1080 FHD (OpenSPA Official)"
      ;;
    "satmaster-pro")
      API_URL="https://api.github.com/repos/mizouh1984/SatMaster-Pro-mizou1984/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/satmasterpro.ipk && (wget --no-check-certificate -q -O /tmp/satmasterpro.ipk https://github.com/mizouh1984/SatMaster-Pro-mizou1984/releases/download/v3.5.1/enigma2-plugin-extensions-satmasterpro_3.5.1_all.ipk || wget --no-check-certificate -q -O /tmp/satmasterpro.ipk https://github.com/mizouh1984/SatMaster-Pro-mizou1984/releases/latest/download/enigma2-plugin-extensions-satmasterpro_3.5.1_all.ipk || curl -fsSLk -o /tmp/satmasterpro.ipk https://github.com/mizouh1984/SatMaster-Pro-mizou1984/releases/latest/download/enigma2-plugin-extensions-satmasterpro_3.5.1_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/satmasterpro.ipk && rm -f /tmp/satmasterpro.ipk'
      CMD_DPKG='rm -rf /tmp/sm_ext && mkdir -p /tmp/sm_ext && (wget --no-check-certificate -q -O /tmp/sm_ext/sm.ipk https://github.com/mizouh1984/SatMaster-Pro-mizou1984/releases/download/v3.5.1/enigma2-plugin-extensions-satmasterpro_3.5.1_all.ipk || wget --no-check-certificate -q -O /tmp/sm_ext/sm.ipk https://github.com/mizouh1984/SatMaster-Pro-mizou1984/releases/latest/download/enigma2-plugin-extensions-satmasterpro_3.5.1_all.ipk || curl -fsSLk -o /tmp/sm_ext/sm.ipk https://github.com/mizouh1984/SatMaster-Pro-mizou1984/releases/latest/download/enigma2-plugin-extensions-satmasterpro_3.5.1_all.ipk) && (cd /tmp/sm_ext && ar -x sm.ipk && (tar -xzf data.tar.gz -C / 2>/dev/null || tar -xf data.tar.* -C /)) && mkdir -p /etc/enigma2/satmaster_backups && rm -rf /tmp/sm_ext && echo "[mizou1984] SatMaster Pro v3.5.1 installed!"'
      PLUGIN_NAME="SatMaster Pro mizou1984 v3.5.1"
      ;;
    "epg-translator-ai-mizouh1984")
      API_URL="https://api.github.com/repos/mizouh1984/epg-translator-ai-mizouh1984/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/epgtrans-mizou.ipk && (wget --no-check-certificate -q -O /tmp/epgtrans-mizou.ipk https://github.com/mizouh1984/epg-translator-ai-mizouh1984/releases/download/v1.1.9/enigma2-plugin-extensions-epgtranslator-ai-mizouh1984_1.1.9_all.ipk || wget --no-check-certificate -q -O /tmp/epgtrans-mizou.ipk https://github.com/mizouh1984/epg-translator-ai-mizouh1984/releases/latest/download/enigma2-plugin-extensions-epgtranslator-ai-mizouh1984_1.1.9_all.ipk || curl -fsSLk -o /tmp/epgtrans-mizou.ipk https://github.com/mizouh1984/epg-translator-ai-mizouh1984/releases/download/v1.1.9/enigma2-plugin-extensions-epgtranslator-ai-mizouh1984_1.1.9_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/epgtrans-mizou.ipk && rm -f /tmp/epgtrans-mizou.ipk'
      CMD_DPKG='rm -f /tmp/epgtrans-mizou.deb && (wget --no-check-certificate -q -O /tmp/epgtrans-mizou.deb https://github.com/mizouh1984/epg-translator-ai-mizouh1984/releases/download/v1.1.9/enigma2-plugin-extensions-epgtranslator-ai-mizouh1984_1.1.9_all.deb || curl -fsSLk -o /tmp/epgtrans-mizou.deb https://github.com/mizouh1984/epg-translator-ai-mizouh1984/releases/download/v1.1.9/enigma2-plugin-extensions-epgtranslator-ai-mizouh1984_1.1.9_all.deb) && dpkg -i --force-overwrite /tmp/epgtrans-mizou.deb && apt-get -f install -y && rm -f /tmp/epgtrans-mizou.deb'
      PLUGIN_NAME="Epg Translator AI mizouh1984 v1.1.9"
      ;;
    "epg-pro-mizouh1984")
      API_URL="https://api.github.com/repos/mizouh1984/epg-pro-mizouh1984/commits?per_page=1"
      CMD_OPKG='rm -rf /tmp/epg-pro-mizou.ipk /usr/lib/enigma2/python/Plugins/Extensions/EPGProMizou1984 2>/dev/null || true; (opkg remove --force-depends enigma2-plugin-extensions-epg-pro-mizou1984 >/dev/null 2>&1 || true); (wget --no-check-certificate -q -O /tmp/epg-pro-mizou.ipk https://github.com/mizouh1984/epg-pro-mizouh1984/releases/download/v3.0.0/enigma2-plugin-extensions-epg-pro-mizouh1984_3.0.0_all.ipk || wget --no-check-certificate -q -O /tmp/epg-pro-mizou.ipk https://github.com/mizouh1984/epg-pro-mizouh1984/releases/latest/download/enigma2-plugin-extensions-epg-pro-mizouh1984_3.0.0_all.ipk || curl -fsSLk -o /tmp/epg-pro-mizou.ipk https://github.com/mizouh1984/epg-pro-mizouh1984/releases/download/v3.0.0/enigma2-plugin-extensions-epg-pro-mizouh1984_3.0.0_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/epg-pro-mizou.ipk && rm -f /tmp/epg-pro-mizou.ipk'
      CMD_DPKG='rm -rf /tmp/epg-pro-mizou.deb /usr/lib/enigma2/python/Plugins/Extensions/EPGProMizou1984 2>/dev/null || true; (dpkg --purge --force-all enigma2-plugin-extensions-epg-pro-mizou1984 >/dev/null 2>&1 || true); (wget --no-check-certificate -q -O /tmp/epg-pro-mizou.deb https://github.com/mizouh1984/epg-pro-mizouh1984/releases/download/v3.0.0/enigma2-plugin-extensions-epg-pro-mizouh1984_3.0.0_all.deb || curl -fsSLk -o /tmp/epg-pro-mizou.deb https://github.com/mizouh1984/epg-pro-mizouh1984/releases/download/v3.0.0/enigma2-plugin-extensions-epg-pro-mizouh1984_3.0.0_all.deb) && dpkg -i --force-overwrite /tmp/epg-pro-mizou.deb && apt-get -f install -y && rm -f /tmp/epg-pro-mizou.deb'
      PLUGIN_NAME="EPG PRO mizouh1984 v3.0.0"
      ;;
    "skyblue-iptv")
      API_URL=""
      CMD_OPKG='rm -f /tmp/skyblueiptv.ipk && (wget --no-check-certificate -q -O /tmp/skyblueiptv.ipk https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skyblueiptv_13.2.2_all.ipk || curl -fsSLk -o /tmp/skyblueiptv.ipk https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skyblueiptv_13.2.2_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/skyblueiptv.ipk && rm -f /tmp/skyblueiptv.ipk'
      CMD_DPKG='rm -f /tmp/skyblueiptv.deb && (wget --no-check-certificate -q -O /tmp/skyblueiptv.deb https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skyblueiptv_13.1.3_all.deb || curl -fsSLk -o /tmp/skyblueiptv.deb https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skyblueiptv_13.1.3_all.deb) && dpkg -i --force-overwrite /tmp/skyblueiptv.deb && apt-get -f install -y && rm -f /tmp/skyblueiptv.deb'
      PLUGIN_NAME="SkyBlue IPTV v13.2.2 (Cinematic 60fps IPTV)"
      ;;
    "mizou1984backup")
      API_URL="https://api.github.com/repos/mizouh1984/mizou1984backup/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/mizou1984backup.ipk && (wget --no-check-certificate -q -O /tmp/mizou1984backup.ipk https://github.com/mizouh1984/mizou1984backup/releases/download/v1.4.1/enigma2-plugin-extensions-mizou1984backup_1.4.1_all.ipk || curl -fsSLk -o /tmp/mizou1984backup.ipk https://github.com/mizouh1984/mizou1984backup/releases/download/v1.4.1/enigma2-plugin-extensions-mizou1984backup_1.4.1_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/mizou1984backup.ipk && rm -f /tmp/mizou1984backup.ipk'
      CMD_DPKG='rm -f /tmp/mizou1984backup.deb && (wget --no-check-certificate -q -O /tmp/mizou1984backup.deb https://github.com/mizouh1984/mizou1984backup/releases/download/v1.4.1/enigma2-plugin-extensions-mizou1984backup_1.4.1_all.deb || curl -fsSLk -o /tmp/mizou1984backup.deb https://github.com/mizouh1984/mizou1984backup/releases/download/v1.4.1/enigma2-plugin-extensions-mizou1984backup_1.4.1_all.deb) && dpkg -i --force-overwrite /tmp/mizou1984backup.deb && apt-get -f install -y && rm -f /tmp/mizou1984backup.deb'
      PLUGIN_NAME="mizou1984backup v1.4.1 (Full Backup & Cloud Vault)"
      ;;
    "ciefp-ai-assistant")
      API_URL="https://api.github.com/repos/ciefp/CiefpAIAssistant/commits?per_page=1"
      CMD_OPKG='SKIP_REBOOT=1 wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpAIAssistant/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='SKIP_REBOOT=1 wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpAIAssistant/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpAI Assistant v1.0 (Groq AI & Local EPG)"
      ;;
    "backup-hdsatelit-ready")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] HDSatelit 0.8.0 Official Backups & Images: https://stb.hdsatelit.com/en/receptoare/" && (mkdir -p /media/hdd/images && curl -fsSLk --max-time 15 https://stb.hdsatelit.com/en/changelog/ | head -n 5 || true)'
      CMD_DPKG='echo "[mizou1984] HDSatelit 0.8.0 Official Backups & Images: https://stb.hdsatelit.com/en/receptoare/"'
      PLUGIN_NAME="[Ready Backup] HDSatelit 0.8.0 Official Image Hub"
      ;;
    "skyblue-audio-pro-v2")
      API_URL=""
      CMD_OPKG='rm -f /tmp/skyblue-audio.ipk && (wget --no-check-certificate -q -O /tmp/skyblue-audio.ipk https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skyblue_1.8.42_all.ipk || curl -fsSLk -o /tmp/skyblue-audio.ipk https://updates.skyblue1.us/e2/enigma2-plugin-extensions-skyblue_1.8.42_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/skyblue-audio.ipk && rm -f /tmp/skyblue-audio.ipk && echo "[mizou1984] SkyBlue Audio PRO portal (M3U/JSON trial): https://updates.skyblue1.us/"'
      CMD_DPKG='echo "[mizou1984] SkyBlue Audio PRO v2.0 requires OE2.0 (opkg). Official portal: https://updates.skyblue1.us/" && exit 1'
      PLUGIN_NAME="SkyBlue Audio PRO v2.0 (Official Suite)"
      ;;
    "soundstream-v48")
      API_URL=""
      CMD_OPKG='((wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh) || (wget -q "--no-check-certificate" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh))'
      CMD_DPKG='((wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh) || (wget -q "--no-check-certificate" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh))'
      PLUGIN_NAME="SoundStream v4.8 (IPAudio Multi-Arch Engine)"
      ;;
    *)
      continue
      ;;
  esac

  if [ -z "$API_URL" ]; then
    continue
  fi

  REMOTE_SHA=$(wget -q --no-check-certificate -U "mizou1984-e2-updater/7.3.0" -O - "$API_URL" 2>/dev/null | grep -oE '"(sha|short_id)"[[:space:]]*:[[:space:]]*"[0-9a-f]+"' | head -n 1 | sed -E 's/.*"([0-9a-f]+)"/\1/' | cut -c1-12)

  if [ -z "$REMOTE_SHA" ]; then
    log "Skipping $PLUGIN_NAME (official source temporarily unreachable)"
    continue
  fi

  LOCAL_SHA=$(grep "^$PLUGIN_ID=" "$SHA_DB" 2>/dev/null | cut -d'=' -f2)

  if [ "$REMOTE_SHA" != "$LOCAL_SHA" ]; then
    log "New upstream update for $PLUGIN_NAME ($LOCAL_SHA -> $REMOTE_SHA). Updating automatically..."
    if [ "$PKG_MGR" = "dpkg" ]; then
      apt-get update -y >/dev/null 2>&1
      sh -c "$CMD_DPKG" >> "$LOG_FILE" 2>&1
    else
      opkg update >/dev/null 2>&1
      sh -c "$CMD_OPKG" >> "$LOG_FILE" 2>&1
    fi

    grep -v "^$PLUGIN_ID=" "$SHA_DB" > "$SHA_DB.tmp" 2>/dev/null || true
    echo "$PLUGIN_ID=$REMOTE_SHA" >> "$SHA_DB.tmp"
    mv "$SHA_DB.tmp" "$SHA_DB"
    UPDATED_ANY=1
    log "Updated $PLUGIN_NAME to upstream $REMOTE_SHA."
  else
    log "$PLUGIN_NAME is up-to-date ($REMOTE_SHA)."
  fi
done < "$INSTALLED_FILE"

if [ "$UPDATED_ANY" -eq 1 ]; then
  log "Upstream updates completed successfully."
  if [ "$1" = "--restart" ]; then
    sync
    if [ "$PKG_MGR" = "dpkg" ]; then
      systemctl restart enigma2
    else
      killall -9 enigma2
    fi
  fi
else
  log "All tracked plugins are up-to-date."
fi

exit 0
