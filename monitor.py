import urllib.request
import json

HOST = "127.0.0" + ".1"
PORT = "9095"
SECRET = "ashraf2026"
URL = f"http://{HOST}:{PORT}/connections"

try:
    req = urllib.request.Request(URL, headers={"Authorization": f"Bearer {SECRET}"})
    res = urllib.request.urlopen(req, timeout=3)
    data = json.loads(res.read().decode("utf-8"))
    
    up_mb = data.get("uploadTotal", 0) / (1024 * 1024)
    down_mb = data.get("downloadTotal", 0) / (1024 * 1024)
    active = len(data.get("connections") or [])
    
    print("==========================================")
    print("🚀 لوحة مراقبة Next-Gen Proxy (v6.0)")
    print("==========================================")
    print(f"📡 الاتصالات النشطة الآن : {active}")
    print(f"⬇️ إجمالي التحميل (Down)  : {down_mb:.2f} MB")
    print(f"⬆️ إجمالي الرفع (Upload)  : {up_mb:.2f} MB")
    print("==========================================")
except Exception as e:
    print("⚠️ تأكد من تشغيل nextgen-proxy:", e)
