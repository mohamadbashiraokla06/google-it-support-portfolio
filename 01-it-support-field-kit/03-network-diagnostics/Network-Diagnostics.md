# Local Network Diagnostics & Troubleshooting Guide

## 1. إعدادات الشبكة المحلية (Local Network Configuration)
| المعامل | القيمة | الوظيفة |
| :--- | :--- | :--- |
| **Network Adapter** | Realtek 8852BE Wi-Fi 6 PCI-E NIC | بطاقة الشبكة اللاسلكية |
| **Physical Address (MAC)** | `[Redacted for OPSEC]` | المعرّف الفيزيائي لبطاقة الشبكة (مخفي للأمان) |
| **DHCP Status** | Enabled (24-Hour Lease) | توزيع تلقائي لعناوين IP من الراوتر |
| **IPv4 Address** | `192.168.1.3` | عنوان الجهاز داخل الشبكة المحلية |
| **Subnet Mask** | `255.255.255.0` (`/24`) | يحدد نطاق الشبكة المحلية (`192.168.1.0/24`) |
| **Default Gateway & DHCP** | `192.168.1.1` | عنوان الراوتر المحلي |
| **Wi-Fi DNS Servers** | `78.110.96.10` / `78.110.96.11` | خوادم DNS الافتراضية من مزود الخدمة |
| **Active Tunnel DNS / Gateway** | `10.98.0.1` | بوابة وخادم DNS لنفق الـ VPN النشط |

---

## 2. مخطط الشبكة ومسار الاتصال (Network Topology)
```mermaid
graph LR
    A[Laptop - Wi-Fi 6<br/>192.168.1.3] -->|Local Wi-Fi| B[Home Router<br/>192.168.1.1]
    B -->|Encrypted VPN Tunnel| C[VPN Gateway & DNS<br/>10.98.0.1]
    C -->|7 Hops| D[Google DNS<br/>8.8.8.8]