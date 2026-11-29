# -*- coding: utf-8 -*-
import os
import time
import uuid
import threading

try:
    from urllib.request import urlopen, Request
except ImportError:
    from urllib2 import urlopen, Request

WORKER_URL = "https://mizouh-stats.hamouzmizou1984.workers.dev/ping"
UID_FILE = "/etc/enigma2/.mizouh_uid"
PING_FILE = "/tmp/.mizouh_last_ping"


def _get_device_uid():
    try:
        if os.path.exists(UID_FILE):
            with open(UID_FILE, "r") as f:
                uid = f.read().strip()
                if uid:
                    return uid
        uid = uuid.uuid4().hex[:16]
        with open(UID_FILE, "w") as f:
            f.write(uid)
        return uid
    except Exception:
        return uuid.uuid4().hex[:16]


def _should_ping_today(app_name):
    marker = "{}_{}".format(PING_FILE, app_name)
    try:
        if os.path.exists(marker):
            last_time = os.path.getmtime(marker)
            if (time.time() - last_time) < 86400:
                return False
        with open(marker, "w") as f:
            f.write(str(int(time.time())))
    except Exception:
        pass
    return True


def _send_ping_worker(app_name, version):
    try:
        if not _should_ping_today(app_name):
            return
        uid = _get_device_uid()
        url = "{}?id={}&app={}&ver={}".format(WORKER_URL, uid, app_name, version)
        req = Request(url, headers={"User-Agent": "Enigma2-Mizouh"})
        urlopen(req, timeout=3).read()
    except Exception:
        pass


def send_active_ping(app_name="quran", version="3.4.0"):
    t = threading.Thread(target=_send_ping_worker, args=(app_name, version))
    t.daemon = True
    t.start()
