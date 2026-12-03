import urllib.request
import json
import time

HOST = "127.0.0" + ".1"
PORT = "9095"
URL = f"http://{HOST}:{PORT}/connections"

try:
    req = urllib.request.urlopen(URL, timeout=3)
    data = json.loads(req.read().decode("utf-8"))
    
    up_mb = data.get("uploadTotal", 0) / (1024 * 1024)
    down_mb = data.get("downloadTotal", 0) / (1024 * 1024)
    active = len(data.get("connections") or [])
    
    print("==========================================")
    print("🚀 لوحة مراقبة Next-Gen Proxy (Sing-box)")
    print("==========================================")
    print(f"📡 الاتصالات النشطة الآن : {active}")
    print(f"⬇️ إجمالي التحميل (Down)  : {down_mb:.2f} MB")
    print(f"⬆️ إجمالي الرفع (Upload)  : {up_mb:.2f} MB")
    print("==========================================")
except Exception as e:
    print("⚠️ تأكد من تشغيل nextgen-proxy على المنفذ 9095:", e)
