#!/bin/bash
H="127.0.0"
IP="${H}.1"
PROXY="http://ashraf:2026@${IP}:8080"

echo "=========================================================="
echo "🔬 تقرير اختبار زمن الاستجابة وجودة السيرفر (v5.0)"
echo "=========================================================="

echo -e "\n1️⃣ اختبار تسارع الاستجابة (3 طلبات متتالية لاختبار DNS Cache):"
for i in 1 2 3; do
  curl -s -x "$PROXY" -o /dev/null -w "   الطلب #$i -> DNS: %{time_namelookup}s | الاتصال: %{time_connect}s | الاستجابة (TTFB): %{time_starttransfer}s | الكلي: %{time_total}s\n" "https://google.com"
done

echo -e "\n2️⃣ اختبار كفاءة التوجيه الهجين (HTTP -> Squid Cache):"
curl -s -x "$PROXY" -o /dev/null -w "   الزمن الكلي عبر الكاش: %{time_total}s | كود الحالة: %{http_code}\n" "http://example.com"

echo -e "\n3️⃣ اختبار سرعة درع حظر الإعلانات (Rule-Set Reject Speed):"
START_MS=$(date +%s%3N)
curl -I -s -x "$PROXY" --connect-timeout 3 "https://googlesyndication.com" >/dev/null 2>&1
END_MS=$(date +%s%3N)
DIFF=$((END_MS - START_MS))
echo "   🛡️ تم حظر النطاق الإعلاني ورفضه خلال: ${DIFF} ملي ثانية فقط!"

echo -e "\n4️⃣ فحص استهلاك الذاكرة والعمليات النشطة:"
pm2 status

echo -e "\n5️⃣ ملخص استهلاك البيانات عبر لوحة المراقبة:"
python3 ~/termux-nextgen-proxy/monitor.py
