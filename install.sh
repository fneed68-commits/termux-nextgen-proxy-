#!/bin/bash
echo "=================================================="
echo "🚀 جاري تثبيت منظومة Termux Next-Gen Proxy (v6.0)"
echo "=================================================="

echo "1️⃣ تحديث الحزم وتثبيت المتطلبات الأساسية..."
pkg update -y && pkg upgrade -y
pkg install sing-box squid nodejs-lts python git -y
npm install -g pm2

echo "2️⃣ تحسين إعدادات Squid لمنع تأخير IPv6 و DNS..."
SQUID_CONF=$(find /data/data/com.termux/files/usr/etc -name "squid.conf" | head -n 1)
if [ -f "$SQUID_CONF" ]; then
  grep -q "dns_v4_first" "$SQUID_CONF" || echo -e "\ndns_v4_first on\ndns_nameservers 1.1.1.1 8.8.8.8" >> "$SQUID_CONF"
fi

echo "3️⃣ فحص ملف الإعدادات وتشغيل السيرفرين عبر PM2..."
sing-box check -c config.json
pm2 start squid --name "squid-proxy" -- -N -d 1
pm2 start sing-box --name "nextgen-proxy" -- run -c config.json
pm2 save

echo "✅ اكتمل التثبيت بنجاح! المنظومة تعمل الآن على المنفذ 8080."
echo "📊 لعرض الإحصائيات شغّل: python3 monitor.py"
