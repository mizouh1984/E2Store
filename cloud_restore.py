# -*- coding: utf-8 -*-
import hashlib
import json
import os
import shutil
import subprocess
import tarfile
import tempfile
import urllib.error
import urllib.request
import uuid

CLOUD_API_URL = "https://e2store-vault-api.hamouzmizou1984.workers.dev"


def get_device_id():
    """نفس دالة البصمة المستخدمة في mizou1984backup لضمان التطابق"""
    try:
        for iface in ("eth0", "wlan0", "end0"):
            path = f"/sys/class/net/{iface}/address"
            if os.path.exists(path):
                with open(path, "r") as f:
                    mac = f.read().strip()
                if mac and mac != "00:00:00:00:00:00":
                    return hashlib.sha256(mac.encode("utf-8")).hexdigest()[:16]
    except Exception:
        pass
    return hashlib.sha256(str(uuid.getnode()).encode("utf-8")).hexdigest()[:16]


def check_cloud_backup():
    """التحقق من وجود نسخة احتياطية على السحابة قبل طلب الـ PIN"""
    device_id = get_device_id()
    url = f"{CLOUD_API_URL}/api/vault/info?id={device_id}"
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "E2Store/CloudVault"})
        with urllib.request.urlopen(req, timeout=15) as resp:
            return json.loads(resp.read().decode("utf-8"))
    except urllib.error.HTTPError as e:
        if e.code == 404:
            return {"ok": False, "exists": False}
        return {"ok": False, "error": f"HTTP {e.code}"}
    except Exception as e:
        return {"ok": False, "error": str(e)}


def decrypt_file(input_enc, output_tar_gz, pin_code):
    """فك تشفير AES-256-CBC باستخدام كود الـ PIN"""
    cmd = [
        "openssl",
        "enc",
        "-d",
        "-aes-256-cbc",
        "-pbkdf2",
        "-in",
        input_enc,
        "-out",
        output_tar_gz,
        "-pass",
        f"pass:{pin_code}",
    ]
    res = subprocess.run(cmd, capture_output=True)
    return res.returncode == 0 and os.path.exists(output_tar_gz)


def merge_settings(filtered_settings_path):
    """دمج ذكي لأسطر الإعدادات الأساسية دون مسح إعدادات الصورة الجديدة"""
    current_settings = "/etc/enigma2/settings"
    if not os.path.exists(filtered_settings_path):
        return

    with open(filtered_settings_path, "r", encoding="utf-8", errors="ignore") as f:
        new_lines = [line.strip() for line in f if "=" in line]
    new_keys = {line.split("=", 1)[0] for line in new_lines}

    existing_lines = []
    if os.path.exists(current_settings):
        with open(current_settings, "r", encoding="utf-8", errors="ignore") as f:
            for line in f:
                s = line.strip()
                if s and "=" in s:
                    key = s.split("=", 1)[0]
                    if key not in new_keys:
                        existing_lines.append(s)

    merged = existing_lines + new_lines
    with open(current_settings, "w", encoding="utf-8") as f:
        f.write("\n".join(merged) + "\n")


def download_and_restore(pin_code, progress_cb=None):
    """
    تحميل النسخة -> فك التشفير بالـ PIN -> فك الضغط -> الاستعادة الآمنة (init 4 / init 3)
    """
    if not pin_code or len(str(pin_code).strip()) < 4:
        return {"ok": False, "message": "كود الـ PIN غير صحيح"}

    device_id = get_device_id()
    work_dir = tempfile.mkdtemp(prefix="e2store_restore_")
    enc_path = os.path.join(work_dir, f"{device_id}.enc")
    tar_path = os.path.join(work_dir, "vault_raw.tar.gz")
    extract_dir = os.path.join(work_dir, "extracted")
    os.makedirs(extract_dir, exist_ok=True)

    try:
        if progress_cb:
            progress_cb("جاري تحميل النسخة المشفرة من سحابة E2Store...")
        url = f"{CLOUD_API_URL}/api/vault/download?id={device_id}"
        req = urllib.request.Request(url, headers={"User-Agent": "E2Store/CloudVault"})
        with urllib.request.urlopen(req, timeout=60) as resp:
            with open(enc_path, "wb") as f:
                f.write(resp.read())

        if progress_cb:
            progress_cb("جاري فك التشفير باستخدام كود الـ PIN...")
        if not decrypt_file(enc_path, tar_path, str(pin_code).strip()):
            return {"ok": False, "message": "فشل فك التشفير! تأكد من صحة كود الـ PIN"}

        if progress_cb:
            progress_cb("جاري استخراج الملفات...")
        with tarfile.open(tar_path, "r:gz") as tar:
            tar.extractall(path=extract_dir)

        # قراءة قائمة البلوجنات إن وجدت لعرضها للمستخدم أو تثبيتها
        plugins_list = []
        manifest_path = os.path.join(extract_dir, "meta", "manifest.json")
        if os.path.exists(manifest_path):
            with open(manifest_path, "r", encoding="utf-8") as f:
                data = json.load(f)
                plugins_list = data.get("plugins", [])

        # إنشاء سكربت استعادة يعمل بعد إيقاف Enigma2 مؤقتاً (init 4 -> استبدال -> init 3)
        if progress_cb:
            progress_cb("جاري تجهيز الاستعادة الآمنة وإعادة تشغيل الواجهة...")

        e2_src = os.path.join(extract_dir, "etc", "enigma2")
        softcam_src = os.path.join(extract_dir, "etc", "tuxbox", "config")
        settings_src = os.path.join(extract_dir, "meta", "settings_filtered")

        # دمج الإعدادات في ملف مؤقت ثم استبداله أثناء init 4
        restore_sh = "/tmp/e2store_apply_restore.sh"
        with open(restore_sh, "w", encoding="utf-8") as sh:
            sh.write("#!/bin/sh\n")
            sh.write("init 4\n")
            sh.write("sleep 3\n")
            if os.path.isdir(e2_src):
                sh.write(f"cp -af '{e2_src}/'* /etc/enigma2/\n")
            if os.path.isdir(softcam_src):
                sh.write("mkdir -p /etc/tuxbox/config\n")
                sh.write(f"cp -af '{softcam_src}/'* /etc/tuxbox/config/\n")
                sh.write("chmod -R 644 /etc/tuxbox/config/* 2>/dev/null || true\n")
            if os.path.exists(settings_src):
                # استدعاء الدمج قبل التشغيل
                merge_settings(settings_src)
            sh.write("sleep 1\n")
            sh.write("init 3\n")
            sh.write(f"rm -rf '{work_dir}' '{restore_sh}'\n")
        os.chmod(restore_sh, 0o755)

        # تشغيل سكربت الاستعادة في الخلفية
        subprocess.Popen(["/bin/sh", restore_sh], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

        return {
            "ok": True,
            "message": "تم فك التشفير بنجاح! جاري الاستعادة وإعادة تشغيل Enigma2...",
            "plugins": plugins_list,
        }

    except urllib.error.HTTPError as e:
        shutil.rmtree(work_dir, ignore_errors=True)
        if e.code == 404:
            return {"ok": False, "message": "لا توجد نسخة احتياطية محفوظة لهذا الجهاز"}
        return {"ok": False, "message": f"خطأ من الخادم (HTTP {e.code})"}
    except Exception as e:
        shutil.rmtree(work_dir, ignore_errors=True)
        return {"ok": False, "message": f"حدث خطأ: {str(e)}"}
