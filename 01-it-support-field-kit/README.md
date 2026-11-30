# Course 1: IT Support Field Kit (Technical Support Fundamentals)

حقيبة دعم فني عملية توثّق المهارات الأساسية في الكورس الأول من شهادة **Google IT Support Professional Certificate**، وتشمل تدقيق العتاد، أنظمة التشغيل، تشخيص الشبكات المحلية، وأتمتة تثبيت البرمجيات.

---

## حالة المشروع (Project Progress)

| المرحلة | المشروع | الحالة | الرابط المباشر |
| :--- | :--- | :--- | :--- |
| **المرحلة 1** | تدقيق العتاد وفحص صحة التخزين (Hardware Audit & SMART) | ✅ مكتمل | [Hardware-Audit.md](01-hardware-audit/Hardware-Audit.md) |
| **المرحلة 2** | فلاشة الإنقاذ متعددة الإقلاع (Ventoy) ومختبر Ubuntu Linux | ⏳ قيد الانتظار | `02-os-and-rescue-usb/` |
| **المرحلة 3** | تشخيص الشبكة المحلية وتحليل توجيه الـ VPN | ✅ مكتمل | [Network-Diagnostics.md](03-network-diagnostics/Network-Diagnostics.md) |
| **المرحلة 4** | أتمتة تثبيت البرمجيات عبر `winget` | ✅ مكتمل | [setup-windows.bat](04-software-provisioning/setup-windows.bat) |

---

## ملخص المراحل المنجزة

### 1. تدقيق العتاد وتوافقية الترقية (`01-hardware-audit`)
* استخراج مواصفات المعالج، الذاكرة، والتخزين عبر أوامر **PowerShell (CIM)**.
* تحليل توافقية الترقية (DDR5 SODIMM، عدد المنافذ المتاحة، التردد الفعلي مقابل المصنعي).
* فحص صحة القرص الصلب عبر **CrystalDiskInfo (S.M.A.R.T.)** مع تطبيق مبدأ **OPSEC** بإخفاء الرقم التسلسلي.
* **التقرير الكامل:** [عرض تقرير تدقيق العتاد](01-hardware-audit/Hardware-Audit.md)

### 3. تشخيص الشبكة المحلية ومسار الاتصال (`03-network-diagnostics`)
* فحص إعدادات الشبكة (`IPv4`, `Subnet Mask`, `Default Gateway`, `DHCP`, `DNS`) عبر `ipconfig /all`.
* تتبع القفزات (`tracert`) واختبار استعلامات النطاقات (`nslookup`) مع رصد عمل نفق الـ **VPN** والتأكد من عدم وجود تسرب DNS.
* رسم مخطط الشبكة (`Mermaid`) وإعداد دليل تشخيص متدرّج لعطل «متصل بالواي فاي ولكن لا يوجد إنترنت».
* **التقرير الكامل:** [عرض تقرير تشخيص الشبكة](03-network-diagnostics/Network-Diagnostics.md)

### 4. أتمتة تثبيت البرمجيات (`04-software-provisioning`)
* بناء سكربت `setup-windows.bat` باستخدام مدير الحزم الرسمي **Windows Package Manager (`winget`)**.
* تطبيق التثبيت الصامت (`--silent`) والموافقة التلقائية على الاتفاقيات لتجهيز أجهزة الدعم الفني بسرعة بعد الفورمات.
* **السكربت الكامل:** [عرض سكربت التثبيت التلقائي](04-software-provisioning/setup-windows.bat)

---

## الأدوات المستخدمة حتى الآن
* **النظام وسطر الأوامر:** Windows CMD, PowerShell (`Get-CimInstance`, `Get-PhysicalDisk`), `winget`, `ipconfig`, `ping`, `tracert`, `nslookup`.
* **فحص العتاد:** CrystalDiskInfo, Task Manager.
* **التوثيق وإدارة الإصدارات:** Git, GitHub, Markdown, Mermaid.