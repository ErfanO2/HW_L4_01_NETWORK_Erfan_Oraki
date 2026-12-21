# تفاوت TCP و UDP
| ویژگی | TCP | UDP |
|---|---|---|
| اتصال | Connection-oriented (3-way handshake) | Connectionless |
| تحویل | تضمین با ACK و ارسال مجدد | بدون تضمین |
| ترتیب | حفظ می‌شود | تضمین نمی‌شود |
| کنترل جریان و ازدحام | دارد | ندارد |
| Header | حداقل 20 بایت | 8 بایت |
| سربار و تأخیر | بیشتر | کمتر |

# پروتکل مناسب هر سرویس
- Video streaming: برای پخش زنده بلادرنگ UDP، چون تأخیر کم مهم‌تر از رسیدن تک‌تک بسته‌هاست. سرویس‌های VOD مثل HLS/DASH معمولاً روی TCP یا QUIC کار می‌کنند.
- FTP: TCP، چون فایل باید کامل و بدون خطا برسد.
- DNS query: معمولاً UDP (پیام کوتاه و سریع)؛ برای پاسخ بزرگ یا zone transfer از TCP.
- HTTP/HTTPS: TCP برای HTTP/1.1 و HTTP/2؛ نسخه HTTP/3 روی QUIC بر بستر UDP است.
- VoIP: صدا معمولاً با UDP (RTP)، چون بسته دیررسیده ارزشی ندارد.
- Database query: TCP، چون صحت و ترتیب داده ضروری است.

# پروتکل‌های در حال استفاده روی این سیستم
```
Active Internet connections (servers and established)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name    
tcp        0      0 127.0.0.53:53           0.0.0.0:*               LISTEN      5974/systemd-resolv 
tcp        0      0 0.0.0.0:22              0.0.0.0:*               LISTEN      1/systemd           
tcp        0      0 127.0.0.54:53           0.0.0.0:*               LISTEN      5974/systemd-resolv 
tcp        0      0 127.0.0.1:631           0.0.0.0:*               LISTEN      1182/cupsd          
tcp        0      0 0.0.0.0:80              0.0.0.0:*               LISTEN      4201/python3        
tcp        0      0 192.168.64.6:22         192.168.64.1:56584      ESTABLISHED 4079/sshd-session:  
tcp        0      0 192.168.64.6:22         192.168.64.1:56260      ESTABLISHED 3826/sshd-session:  
tcp6       0      0 ::1:631                 :::*                    LISTEN      1182/cupsd          
tcp6       0      0 :::5201                 :::*                    LISTEN      1185/iperf3         
tcp6       0      0 :::22                   :::*                    LISTEN      1/systemd           
udp        0      0 0.0.0.0:5353            0.0.0.0:*                           928/avahi-daemon: r 
udp        0      0 127.0.0.54:53           0.0.0.0:*                           5974/systemd-resolv 
udp        0      0 127.0.0.53:53           0.0.0.0:*                           5974/systemd-resolv 
udp        0      0 192.168.64.6:68         192.168.64.1:67         ESTABLISHED 1019/NetworkManager 
udp        0      0 127.0.0.1:323           0.0.0.0:*                           1030/chronyd        
udp6       0      0 :::5353                 :::*                                928/avahi-daemon: r 
udp6       0      0 ::1:323                 :::*                                1030/chronyd        
```
