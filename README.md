# 🚀 E2Store (`mizou1984store`) — v7.1.0

**E2Store** is a modern, all-in-one Enigma2 plugin, skin, softcam, and live image browser panel designed for maximum stability, fast updates, and smart receiver maintenance.

---

## ✨ What's New in v7.1.0

### 🆕 New Features & Official Suite Hub
* **SatMaster Pro mizou1984 v3.5.1** added directly to the store.
* **mizouh1984 Official Suite Hub:** Manage and update all official mizouh1984 plugins with **1-Click Update All**.
* **jsDelivr CDN Mirrors:** Faster, more reliable package delivery and update checks without server downtime.

### 🛠️ Stability & EGAMI Fixes
* **Duplicate `/usr/lib64` Cleanup:** Automatic detection and cleanup of conflicting library files.
* **`--force-reinstall` IPK Upgrade Fix:** Ensures smooth package upgrades over older versions without `opkg` conflicts.
* **Atomic `py_compile` Verification:** Verifies Python bytecode integrity during auto-updates to prevent crashes or bootloops.

### 🧹 Proactive Maintenance
* **Smart Flash Cleaner:** Safely clears `opkg`/`apt` caches, EPG cache, extra bootlogos, and old crash logs to free up flash memory.
* **Uninstall Orphan Config Prompt:** Automatically asks whether to remove leftover configuration files when uninstalling a plugin.
* **Pre-Install Compatibility Gate:** Checks receiver compatibility before installing packages to protect your image.

### 📱 QR Web Panel & Safety
* **Live Telemetry:** Real-time monitoring of **Flash / RAM / Swap** usage and active **Softcam** status.
* **Phone File Upload:** Upload `.ipk` packages, channel lists, and softcam configs directly from your smartphone browser.
* **Pre-Update Snapshots:** Automatic safety snapshots created before major updates.
* **Safe Skin Guard:** Protects your Enigma2 GUI from crashing if an incompatible skin is applied.

---

## 📦 Installation

Run the following command via **Telnet / SSH** on your Enigma2 receiver:

```bash
wget -qO- [https://raw.githubusercontent.com/mizouh1984/mizou1984store/main/installer.sh](https://raw.githubusercontent.com/mizouh1984/mizou1984store/main/installer.sh) | sh
