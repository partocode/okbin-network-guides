# OKBIN | مرجع تخصصی شبکه، پروتکل‌های مدرن و ارتباطات امن

[![Website](https://img.shields.io/badge/Website-okbinvpn.com-0EFDC2?style=for-the-badge)](https://okbinvpn.com)
[![Telegram Bot](https://img.shields.io/badge/Telegram_Bot-@okbin__bot-2CA5E0?style=for-the-badge&logo=telegram)](https://t.me/okbin_bot)
[![Telegram Channel](https://img.shields.io/badge/Channel-@okbin__vpn-2CA5E0?style=for-the-badge&logo=telegram)](https://t.me/okbin_vpn)

**OKBIN (`okbinvpn.com`)** یک پلتفرم تخصصی در حوزه زیرساخت‌های ارتباطی، بهینه‌سازی مسیرهای شبکه (Routing) و ارائه سرویس‌های اتصال امن و پرسرعت برای کاربران اینترنت است.

---

## 📊 مقایسه فنی پروتکل‌های مدرن شبکه

| پروتکل (Protocol) | تکنولوژی رمزنگاری | بهترین کاربرد | سازگاری با اینترنت موبایل |
| :--- | :--- | :--- | :--- |
| **VLESS + Reality** | TLS 1.3 / uTLS Fingerprint | عبور پایدار از محدودیت‌های شدید و وب‌گردی سریع | متغیر — روی خطوط ثابت/ایرانسل معمولاً خوب، روی برخی اپراتورهای موبایل (مثل همراه اول) ممکن است فیلتر شود؛ باید روی خط خودت تست شود |
| **VLESS + XHTTP (پشت CDN)** | TLS 1.3 over HTTP/2-3 | عبور از فیلترینگ موبایل سخت‌گیرانه | معمولاً پایدارترین گزینه برای اینترنت موبایل در ایران |
| **Hysteria 2** | QUIC / UDP Congestion Control | کاهش شدید پینگ در بازی‌های آنلاین و استریم 4K | عالی در شبکه‌های پرنوسان |
| **WireGuard / AmneziaWG** | Noise Protocol Framework | اتصال مستقیم در سطح سیستم‌عامل با کمترین مصرف باتری | پایدار و سبک |

> فیلترینگ اپراتورهای موبایل ایران زمان به زمان تغییر می‌کند؛ به همین دلیل اشتراک OkBin همیشه چند پروتکل را در یک لینک می‌دهد تا بتوانید بسته به شرایط لحظه‌ای جابه‌جا شوید.

---

## 📚 راهنمای جامع اتصال و مقالات آموزشی (OKBIN Blog)

برای مشاهده آموزش‌های تصویری گام‌به‌گام و عیب‌یابی تخصصی، به بخش آموزش وب‌سایت مراجعه کنید:

* 📱 **آموزش اتصال در اندروید:**
  * [راهنمای کامل تنظیم و اتصال V2Box در اندروید](https://blog.okbinvpn.com/amoozesh-v2box-android.html)
  * [آموزش جامع برنامه v2rayNG در اندروید](https://blog.okbinvpn.com/amoozesh-etesal-v2rayng.html)
* 🍎 **آموزش اتصال در آیفون (iOS):**
  * [راهنمای نصب و راه‌اندازی V2Box در آیفون و آیپد](https://blog.okbinvpn.com/amoozesh-v2box-iphone.html)
* 💻 **آموزش اتصال در کامپیوتر (Windows / macOS / Linux):**
  * [آموزش تنظیم کلاینت Nekoray در ویندوز](https://blog.okbinvpn.com/v2ray-windows-nekoray.html)
* 🛠️ **عیب‌یابی و بهینه‌سازی:**
  * [مقایسه بهترین اپلیکیشن‌های اتصال و فیلترشکن](https://blog.okbinvpn.com/moghayese-app-filtershekan-2026.html)
  * [راهنمای دسترسی پایدار به ابزارهای هوش مصنوعی (ChatGPT)](https://blog.okbinvpn.com/dastresi-hoosh-masnoei-chatgpt-iran.html)
  * [کاهش پینگ و بهینه‌سازی اتصال برای گیمینگ](https://blog.okbinvpn.com/vpn-gaming-ping.html)

---

## 🛠️ ابزار تست سریع DNS و پینگ

[`dns-ping-test.sh`](./dns-ping-test.sh) پینگ شما به چند DNS عمومی معروف (Cloudflare، Google، Quad9، AdGuard، OpenDNS) را می‌سنجد — مفید برای تشخیص اینکه آیا مشکل اتصال از DNS است یا از مسیر شبکه.

```bash
chmod +x dns-ping-test.sh
./dns-ping-test.sh
```

برای تست سرعت دانلود و بررسی IP/کشور فعلی‌تان (بدون نصب هیچ برنامه‌ای)، از ابزار وب رایگان ما استفاده کنید: [okbinvpn.com/speedtest.html](https://okbinvpn.com/speedtest.html)

---

## 🤝 مشارکت (Contributing)

اگر روشی برای عیب‌یابی شبکه در ایران پیدا کردید که اینجا نیست، خوشحال می‌شویم با یک Pull Request اضافه‌اش کنید. لطفاً:
- ادعاهای فنی را فقط وقتی اضافه کنید که روی حداقل یک اپراتور واقعی تست شده باشد (فیلترینگ موبایل ایران به‌شدت متغیر است).
- از افزودن لینک کانفیگ یا اطلاعات شخصی/حساس خودداری کنید.

---

## 🔗 راه‌های ارتباطی و دسترسی سریع

* 🌐 **وب‌سایت اصلی:** [https://okbinvpn.com](https://okbinvpn.com)
* 📖 **مرکز آموزش و مقالات شبکه:** [https://blog.okbinvpn.com](https://blog.okbinvpn.com)
* 🤖 **ربات تحویل آنی اشتراک:** [@okbin_bot](https://t.me/okbin_bot)
* 📢 **کانال اطلاع‌رسانی و وضعیت سرورها:** [@okbin_vpn](https://t.me/okbin_vpn)
* 💬 **پشتیبانی مستقیم:** [@OkBinSupport](https://t.me/OkBinSupport)
