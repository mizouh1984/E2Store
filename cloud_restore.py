# -*- coding: utf-8 -*-
from __future__ import print_function
import hashlib
import io
import json
import os
import shutil
import ssl
import subprocess
import tarfile
import tempfile

try:
    from urllib.request import Request, urlopen
    from urllib.error import HTTPError
except ImportError:
    from urllib2 import Request, urlopen, HTTPError

CLOUD_API_URL = "https://e2store-vault-api.hamouzmizou1984.workers.dev"
CLOUD_CONNECT_TIMEOUT = 30
CLOUD_TRANSFER_TIMEOUT = 300  # 5 minutes for large 20-50MB+ encrypted vaults


def _read_first_existing(paths):
    for p in paths:
        if os.path.isfile(p):
            try:
                with io.open(p, "r", encoding="utf-8", errors="ignore") as f:
                    val = f.read().strip()
                if val:
                    return val
            except Exception:
                pass
    return ""


def get_device_id():
    """
    Computes the exact deterministic 24-char hardware fingerprint (X-Device-ID)
    copied from mizou1984backup/plugin/cloud_vault.py so E2Store locates the
    exact same Cloudflare R2 vault path: backups/<device_id>/latest.enc
    """
    mac = _read_first_existing([
        "/sys/class/net/eth0/address",
        "/sys/class/net/wlan0/address",
        "/sys/class/net/enp0s3/address",
    ])
    box = _read_first_existing([
        "/proc/stb/info/boxtype",
        "/proc/stb/info/model",
        "/etc/hostname",
    ])
    mach = _read_first_existing(["/etc/machine-id", "/var/lib/dbus/machine-id"])
    raw_seed = "%s|%s|%s|mizou1984_vault" % (mac.lower(), box.lower(), mach.lower())
    digest = hashlib.sha256(raw_seed.encode("utf-8")).hexdigest()
    return digest[:24]


def short_device_id(device_id=None):
    dev = device_id or get_device_id()
    return "MIZOU-%s" % dev[:8].upper()


def _normalize_worker_url(url):
    raw = (url or CLOUD_API_URL or "").strip().rstrip("/")
    if not raw:
        return ""
    if not raw.startswith("http://") and not raw.startswith("https://"):
        raw = "https://" + raw.lstrip("/")
    return raw


def _ssl_context():
    if hasattr(ssl, "_create_unverified_context"):
        return ssl._create_unverified_context()
    return None


def _find_curl():
    which_fn = getattr(shutil, "which", None)
    if which_fn:
        found = which_fn("curl")
        if found:
            return found
    for candidate in ("/usr/bin/curl", "/bin/curl", "/usr/local/bin/curl"):
        if os.path.isfile(candidate) and os.access(candidate, os.X_OK):
            return candidate
    return None


def _run_curl(args, timeout_sec=CLOUD_TRANSFER_TIMEOUT):
    proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    try:
        out, err = proc.communicate(timeout=timeout_sec + 15)
    except TypeError:
        out, err = proc.communicate()
    out_txt = out.decode("utf-8", "ignore") if isinstance(out, bytes) else str(out)
    err_txt = err.decode("utf-8", "ignore") if isinstance(err, bytes) else str(err)
    return proc.returncode, out_txt, err_txt


def _curl_get_text(curl_bin, url, headers, timeout_sec=30):
    args = [
        curl_bin, "-sS", "-k", "-L",
        "--connect-timeout", str(CLOUD_CONNECT_TIMEOUT),
        "--max-time", str(timeout_sec),
        "-w", "\n__HTTP_CODE__:%{http_code}",
    ]
    for hk, hv in headers.items():
        args.extend(["-H", "%s: %s" % (hk, hv)])
    args.append(url)
    rc, out_txt, err_txt = _run_curl(args, timeout_sec=timeout_sec)
    http_code = 0
    body = out_txt
    if "__HTTP_CODE__:" in out_txt:
        parts = out_txt.rsplit("__HTTP_CODE__:", 1)
        body = parts[0].strip()
        try:
            http_code = int(parts[1].strip())
        except Exception:
            http_code = 0
    ok = (rc == 0 and 200 <= http_code < 300)
    if not ok and not body:
        body = err_txt.strip() or ("HTTP %d" % http_code)
    return ok, http_code, body


def _curl_download_file(curl_bin, url, dest_path, headers, timeout_sec=CLOUD_TRANSFER_TIMEOUT):
    args = [
        curl_bin, "-sS", "-k", "-L",
        "--connect-timeout", str(CLOUD_CONNECT_TIMEOUT),
        "--max-time", str(timeout_sec),
        "-o", dest_path,
        "-w", "%{http_code}",
    ]
    for hk, hv in headers.items():
        args.extend(["-H", "%s: %s" % (hk, hv)])
    args.append(url)
    rc, out_txt, err_txt = _run_curl(args, timeout_sec=timeout_sec)
    try:
        http_code = int(out_txt.strip())
    except Exception:
        http_code = 0
    if rc == 0 and 200 <= http_code < 300 and os.path.isfile(dest_path) and os.path.getsize(dest_path) > 0:
        return True, http_code, ""
    return False, http_code, (err_txt.strip() or ("HTTP %d" % http_code))


def _run_openssl(args, pin):
    env = os.environ.copy()
    env["MIZOU_VAULT_PIN"] = str(pin)
    try:
        proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE, env=env)
        _out, err = proc.communicate()
        err_txt = err.decode("utf-8", "ignore") if isinstance(err, bytes) else str(err)
        return proc.returncode, err_txt.strip()
    except Exception as err:
        return -1, "OpenSSL execution error: %s" % err


def decrypt_file(input_enc, output_tar_gz, pin_code):
    """Decrypts AES-256-CBC archive matching mizou1984backup (PBKDF2 100k iter + legacy fallback)."""
    if not os.path.isfile(input_enc):
        return False
    cmd_pbkdf2 = [
        "openssl", "enc", "-d", "-aes-256-cbc", "-pbkdf2", "-iter", "100000",
        "-in", input_enc, "-out", output_tar_gz, "-pass", "env:MIZOU_VAULT_PIN",
    ]
    rc, _err = _run_openssl(cmd_pbkdf2, pin_code)
    if rc != 0 or not os.path.isfile(output_tar_gz) or os.path.getsize(output_tar_gz) == 0:
        cmd_legacy = [
            "openssl", "enc", "-d", "-aes-256-cbc",
            "-in", input_enc, "-out", output_tar_gz, "-pass", "env:MIZOU_VAULT_PIN",
        ]
        rc, _err = _run_openssl(cmd_legacy, pin_code)
    return rc == 0 and os.path.isfile(output_tar_gz) and os.path.getsize(output_tar_gz) > 0


def check_cloud_backup(worker_url=None):
    """Checks Cloudflare Worker /check using X-Device-ID (matches mizou1984backup v1.4.1)."""
    base_url = _normalize_worker_url(worker_url)
    dev_id = get_device_id()
    short_id = short_device_id(dev_id)
    if not base_url:
        return {"ok": False, "found": False, "exists": False, "device_id": dev_id, "short_id": short_id, "error": "Empty Worker URL"}
    headers = {
        "User-Agent": "E2Store/CloudVault",
        "X-Device-ID": dev_id,
    }
    check_url = "%s/check" % base_url
    try:
        curl_bin = _find_curl()
        if curl_bin:
            ok, http_code, body = _curl_get_text(curl_bin, check_url, headers, timeout_sec=CLOUD_CONNECT_TIMEOUT)
            if http_code == 404:
                return {"ok": True, "found": False, "exists": False, "device_id": dev_id, "short_id": short_id}
            if not ok:
                return {"ok": False, "found": False, "exists": False, "device_id": dev_id, "short_id": short_id, "error": body or ("HTTP %d" % http_code)}
            info = json.loads(body)
        else:
            req = Request(check_url, headers=headers)
            ctx = _ssl_context()
            resp = urlopen(req, timeout=CLOUD_CONNECT_TIMEOUT, context=ctx) if ctx else urlopen(req, timeout=CLOUD_CONNECT_TIMEOUT)
            info = json.loads(resp.read().decode("utf-8", "ignore"))
        is_found = bool(info.get("found") or info.get("exists"))
        info["ok"] = bool(info.get("ok", True))
        info["found"] = is_found
        info["exists"] = is_found
        info["device_id"] = dev_id
        info["short_id"] = short_id
        return info
    except HTTPError as herr:
        if herr.code == 404:
            return {"ok": True, "found": False, "exists": False, "device_id": dev_id, "short_id": short_id}
        return {"ok": False, "found": False, "exists": False, "device_id": dev_id, "short_id": short_id, "error": "HTTP %s" % herr.code}
    except Exception as err:
        return {"ok": False, "found": False, "exists": False, "device_id": dev_id, "short_id": short_id, "error": str(err)}


def merge_settings(filtered_settings_path):
    """Smart merge of essential /etc/enigma2/settings keys without wiping new image defaults."""
    current_settings = "/etc/enigma2/settings"
    if not os.path.isfile(filtered_settings_path):
        return
    with io.open(filtered_settings_path, "r", encoding="utf-8", errors="ignore") as f:
        new_lines = [line.strip() for line in f if "=" in line]
    new_keys = set([line.split("=", 1)[0] for line in new_lines])
    existing_lines = []
    if os.path.isfile(current_settings):
        with io.open(current_settings, "r", encoding="utf-8", errors="ignore") as f:
            for line in f:
                s = line.strip()
                if s and "=" in s and s.split("=", 1)[0] not in new_keys:
                    existing_lines.append(s)
    merged = existing_lines + new_lines
    with io.open(current_settings, "w", encoding="utf-8") as f:
        f.write(u"\n".join([x if isinstance(x, type(u"")) else x.decode("utf-8", "ignore") for x in merged]) + u"\n")


def download_and_restore(pin_code, worker_url=None, progress_cb=None):
    """
    Downloads backups/<device_id>/latest.enc (300s curl/urllib timeout), decrypts with
    OpenSSL PBKDF2 + PIN, safely extracts & restores configs/channels/softcams, and triggers GUI reload.
    """
    pin = str(pin_code or "").strip()
    if len(pin) < 4:
        return {"ok": False, "message": "Invalid PIN code (min 4 characters)."}

    base_url = _normalize_worker_url(worker_url)
    dev_id = get_device_id()
    short_id = short_device_id(dev_id)
    work_dir = tempfile.mkdtemp(prefix="e2store_restore_")
    enc_path = os.path.join(work_dir, "%s.enc" % dev_id)
    tar_path = os.path.join(work_dir, "vault_raw.tar.gz")
    extract_dir = os.path.join(work_dir, "extracted")
    try:
        os.makedirs(extract_dir)
    except Exception:
        pass

    try:
        if progress_cb:
            progress_cb("Downloading encrypted vault (%s)..." % short_id)
        headers = {
            "User-Agent": "E2Store/CloudVault",
            "X-Device-ID": dev_id,
        }
        dl_url = "%s/download" % base_url
        curl_bin = _find_curl()
        if curl_bin:
            ok, _code, err_txt = _curl_download_file(curl_bin, dl_url, enc_path, headers, timeout_sec=CLOUD_TRANSFER_TIMEOUT)
            if not ok:
                return {"ok": False, "message": "Cloud download failed: %s" % err_txt}
        else:
            req = Request(dl_url, headers=headers)
            ctx = _ssl_context()
            resp = urlopen(req, timeout=CLOUD_TRANSFER_TIMEOUT, context=ctx) if ctx else urlopen(req, timeout=CLOUD_TRANSFER_TIMEOUT)
            with open(enc_path, "wb") as ef:
                ef.write(resp.read())

        if progress_cb:
            progress_cb("Decrypting backup locally with OpenSSL...")
        if not decrypt_file(enc_path, tar_path, pin):
            return {"ok": False, "message": "Decryption failed! Check your PIN code."}

        if progress_cb:
            progress_cb("Extracting & restoring channels, softcam and settings...")
        try:
            with tarfile.open(tar_path, "r:*") as tf:
                for member in tf.getmembers():
                    mname = member.name.lstrip("/")
                    if ".." in mname.split("/"):
                        continue
                    tf.extract(member, extract_dir)
        except Exception as err:
            return {"ok": False, "message": "Archive extract error: %s" % err}

        # Check for nested mizou1984backup settings overlay or direct root extraction
        settings_overlay = os.path.join(extract_dir, "etc", "enigma2", "settings")
        if os.path.isfile(settings_overlay):
            merge_settings(settings_overlay)
            try:
                os.remove(settings_overlay)
            except Exception:
                pass

        for root, _dirs, files in os.walk(extract_dir):
            rel_dir = os.path.relpath(root, extract_dir)
            dst_dir = "/" if rel_dir == "." else os.path.join("/", rel_dir)
            if not os.path.isdir(dst_dir):
                try:
                    os.makedirs(dst_dir)
                except Exception:
                    continue
            for fname in files:
                src_f = os.path.join(root, fname)
                dst_f = os.path.join(dst_dir, fname)
                try:
                    shutil.copy2(src_f, dst_f)
                except Exception:
                    pass

        try:
            subprocess.Popen(
                '(sleep 2; wget -qO- "http://127.0.0.1/web/servicelistreload?mode=0" >/dev/null 2>&1 || true; '
                'if [ -f /var/lib/dpkg/status ]; then systemctl restart enigma2; else killall -9 enigma2; fi) >/dev/null 2>&1 &',
                shell=True,
            )
        except Exception:
            pass
        return {
            "ok": True,
            "device_id": dev_id,
            "short_id": short_id,
            "message": "Cloud Vault restored (%s)! Restarting Enigma2 GUI..." % short_id,
        }
    except Exception as err:
        return {"ok": False, "message": "Restore failed: %s" % err}
    finally:
        try:
            shutil.rmtree(work_dir)
        except Exception:
            pass
