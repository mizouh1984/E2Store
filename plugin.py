# -*- coding: utf-8 -*-
from __future__ import print_function
import os
from Screens.MessageBox import MessageBox


def get_free_flash_mb(path="/"):
    try:
        st = os.statvfs(path)
        free_bytes = st.f_bavail * st.f_frsize
        return round(free_bytes / (1024.0 * 1024.0), 1)
    except Exception:
        return 999.0


# ==============================================================================
# mizou1984 E2 Store — Exclusive Edition by mizou1984 (v4.2.0)
# Full-Screen Dark Frameless UI (wfNoBorder) + Enlarged Custom Plugin Icon
# Silent Background Auto-Update + Direct Official Developer Sources
# Compatible with: OpenATV, OpenPLi, OpenBH, Egami, PurE2, OpenSPA, VTi, DreamOS
# Python Support: Python 2.7 & Python 3.x (3.9 -> 3.14+)
# ==============================================================================

import json
import os
import re
import ssl
import sys
import time
import uuid
import threading

try:
    from urllib.request import urlopen, Request
except ImportError:
    from urllib2 import urlopen, Request

from Plugins.Plugin import PluginDescriptor
from Screens.Screen import Screen
from Screens.MessageBox import MessageBox
from Screens.Console import Console
from Components.ActionMap import ActionMap
from Components.MenuList import MenuList
from Components.Label import Label
from enigma import getDesktop, eTimer

PLUGIN_VERSION = "5.6.0"
BRAND_MARK = "mizou1984 Exclusive"
UPDATE_FEED_BASE = "https://raw.githubusercontent.com/mizouh1984/E2Store/main"

STATS_WORKER_URL = "https://mizouh-stats.hamouzmizou1984.workers.dev/ping"
STATS_UID_FILE = "/etc/enigma2/.mizouh_uid"
STATS_PING_FILE = "/tmp/.mizouh_last_ping"

IS_DREAMOS = os.path.exists("/var/lib/dpkg/status")
DESKTOP_WIDTH = getDesktop(0).size().width()
PLUGIN_DIR = "/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store"
STATE_DIR = "/etc/mizou1984_store"
INSTALLED_FILE = os.path.join(STATE_DIR, "installed.list")
AUTO_UPDATER_BIN = os.path.join(PLUGIN_DIR, "auto_updater.sh")
AUTO_SCHEDULE = "0 4 * * *"

CATEGORIES = [
    ("all", "All Plugins — Direct Official Sources", "Browse all verified Enigma2 plugins from top developers with live official source installation."),
    ("panels", "Panels & Addon Stores", "AJPanel, SkyBlue Panel, Ciefp (CIFP), Levi45 Addons, AIO Panel, Linuxsat-Panel and DreamSat Panel."),
    ("softcams", "Softcams & Keys (OSCam / NCam / All Cams)", "All OSCam & NCam builds, Gosat/GCam, PowerCam, CCcam, RevCam, UltraCam, Levi45 Multicam & KeyAdder."),
    ("iptv", "IPTV & Stalker Players", "XStreamity, XKlass, BouquetMakerXtream, MultiStalker Pro, E2m3u2bouquet and Vavoo."),
    ("sports_media", "Sports & Media", "FootOnsat live match schedules, E2iPlayer VOD library and YouTube-E2 4K."),
    ("epg_subtitles", "Subtitles & EPG Tools", "Subssupport Arabic mod, EPGImport Dorik Mod, EPG Grabber and ArabicSavior."),
    ("skins", "FullHD & 4K Skins", "Aglare-FHD, NitroAdvanceFHD, Slyk Q, Slyk Onyx, Glamour Aura, oDreamy-FHD, Youchie-PLI, BlackHarmony, MetrixFHD & PD1LOI."),
    ("system_tools", "System Tools & WireGuard VPN", "WireGuard VPN, RaedQuickSignal, ServiceApp Exteplayer3, BackupSuite, Foreca and CacheFlush."),
    ("picons_feeds", "Picons & Official Feeds", "Chocholousek Picons updater and MOHAMED_OS Universal Feed."),
]

PLUGIN_CATALOG = [
    {
        "id": "ajpanel",
        "name": "AJPanel",
        "developer": "biko & A.J. (AJPanel)",
        "category": "panels",
        "version": "10.8.2",
        "size": "1.8 MB",
        "description": "AJPanel by biko & A.J. (AJPanel) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "linuxsat-panel",
        "name": "Linuxsat-Panel",
        "developer": "Lululla (Linuxsat)",
        "category": "panels",
        "version": "2.5.4",
        "size": "2.4 MB",
        "description": "Linuxsat-Panel by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/LinuxsatPanel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/LinuxsatPanel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "dreamsat-panel",
        "name": "DreamSat Panel",
        "developer": "Madhouse & DreamSat",
        "category": "panels",
        "version": "1.6.2",
        "size": "1.5 MB",
        "description": "DreamSat Panel by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/DreamSatPanel/Panel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/DreamSatPanel/Panel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "levi45-panel",
        "name": "Levi45 Addons Panel",
        "developer": "Levi45",
        "category": "panels",
        "version": "10.4",
        "size": "1.2 MB",
        "description": "Levi45 Addons Panel by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-panel",
        "name": "SkyBlue Panel",
        "developer": "Madhouse & DreamSat",
        "category": "panels",
        "version": "3.8",
        "size": "1.6 MB",
        "description": "SkyBlue Panel by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/LinuxsatPanel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/LinuxsatPanel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-panel",
        "name": "Ciefp Panel (CIFP)",
        "developer": "Ciefp (CIFP)",
        "category": "panels",
        "version": "2.9",
        "size": "1.4 MB",
        "description": "Ciefp Panel (CIFP) by Ciefp (CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "aio-panel",
        "name": "AIO Panel (All-In-One)",
        "developer": "Lululla (Linuxsat)",
        "category": "panels",
        "version": "5.4",
        "size": "1.9 MB",
        "description": "AIO Panel (All-In-One) by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/LinuxsatPanel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/LinuxsatPanel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "oscam-emu-mohamed",
        "name": "OSCam-Emu Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "version": "11856-r802",
        "size": "2.1 MB",
        "description": "OSCam-Emu Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ncam-emu-mohamed",
        "name": "NCam-Emu Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "version": "15.2-r0",
        "size": "2.0 MB",
        "description": "NCam-Emu Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/ncam-installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/ncam-installer.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "levi45-multicam",
        "name": "Levi45 Multicam Manager",
        "developer": "Levi45",
        "category": "softcams",
        "version": "10.6-r3",
        "size": "980 KB",
        "description": "Levi45 Multicam Manager by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Multicam/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Multicam/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "keyadder",
        "name": "KeyAdder",
        "developer": "fairbird (رائد)",
        "category": "softcams",
        "version": "8.7",
        "size": "640 KB",
        "description": "KeyAdder by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "oscam-icam",
        "name": "OSCam-ICam (Sky DE/IT/UK)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "version": "11856-icam-v9",
        "size": "2.2 MB",
        "description": "OSCam-ICam (Sky DE/IT/UK) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/oscam-icam-installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/oscam-icam-installer.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-smod",
        "name": "OSCam-Smod Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "version": "11856-smod",
        "size": "1.9 MB",
        "description": "OSCam-Smod Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-samur",
        "name": "OSCam Samur Edition",
        "developer": "Levi45",
        "category": "softcams",
        "version": "11856-samur",
        "size": "2.1 MB",
        "description": "OSCam Samur Edition by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Multicam/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg":
