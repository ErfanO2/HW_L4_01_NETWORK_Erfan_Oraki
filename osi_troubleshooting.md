# مدل OSI و عیب‌یابی

## هفت لایه
1. Physical: انتقال بیت‌ها به صورت سیگنال (کابل، فیبر، رادیو).
2. Data Link: انتقال frame در شبکه محلی با آدرس MAC (Ethernet، Switch).
3. Network: آدرس‌دهی IP و مسیریابی packet بین شبکه‌ها (Router).
4. Transport: ارتباط بین برنامه‌ها با شماره پورت (TCP، UDP).
5. Session: ایجاد، نگهداری و پایان نشست بین دو طرف.
6. Presentation: قالب‌بندی، فشرده‌سازی و رمزنگاری داده (TLS معمولاً اینجا توضیح داده می‌شود).
7. Application: سرویس‌های مورد استفاده برنامه‌ها (HTTP، DNS، SSH).

## سناریو: کاربر نمی‌تواند به وب‌سایت دسترسی داشته باشد
| لایه | چه چیزی بررسی شود | دستور |
|---|---|---|
| 1 | اتصال کابل یا Wi-Fi، فعال بودن کارت شبکه | `ip -s link` و `sudo ethtool IFACE` |
| 2 | جدول همسایه‌ها و MAC مربوط به Gateway | `ip neigh` |
| 3 | IP، Gateway، مسیر تا مقصد | `ip addr`، `ip route`، `ping 8.8.8.8`، `traceroute 8.8.8.8` |
| 4 | باز بودن پورت 80/443 و مسدود نبودن توسط فایروال | `nc -zv example.com 443`، `sudo ufw status` |
| 5 | برقرار ماندن نشست، timeout یا قطع ناگهانی | `ss -tn`، `curl -v https://example.com` |
| 6 | اعتبار گواهی، نسخه TLS، ساعت سیستم | `openssl s_client -connect example.com:443 -servername example.com` |
| 7 | DNS، کد وضعیت HTTP، سرویس وب و لاگ‌ها | `dig example.com`، `curl -I https://example.com`، `journalctl -u nginx` |

نکته: لایه‌های 5 تا 7 در پشته TCP/IP در هم ادغام شده‌اند و مرز عملی آن‌ها دقیق نیست.
DNS پروتکل لایه 7 است، اما خرابی آن جلوی شروع اتصال را می‌گیرد؛ پس در عمل زود بررسی می‌شود.
