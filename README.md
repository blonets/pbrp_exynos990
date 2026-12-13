# PitchBlack Recovery (PBRP) — Galaxy Note20 Ultra 5G (c2s)

**English** | [العربية](#العربية)

Custom PitchBlack Recovery built from source for the Samsung Galaxy
Note20 Ultra 5G (SM-N986B / SM-N985F, codename **c2s**, Exynos 990),
with EROFS support, F2FS compression, and full data-decryption flags.

> **Maintained by [Osama Abotmmaa](https://github.com/blonets)**,
> built and reviewed with **Muse** (Meta AI personal assistant).
> بناه ويراجعه أسامة أبو طماعة بالتعاون مع Muse.

## Features

- **Kernel:** ExtremeKernel 4.19.325 — EROFS + ZIP, F2FS compression
  (lzo/lz4/zstd), sdfat/exFAT, NTFS, overlayfs, FS encryption.
- **Decryption:** FBE + fscrypt policy 2 + metadata decrypt,
  keymaster/gatekeeper libraries included.
- **Tools:** lptools/lpdump, magiskboot, resetprop, pigz, NTFS-3G,
  exFAT, parted, sgdisk, zip/tar, fastbootd, blkdiscard, screenshots
  (fb2png), JPEG support, encrypted backups (openaes), flashlight.
- **USB:** full configfs init (adb / MTP / fastboot) restored from the
  proven VulcanROM build.
- **Safety checks in CI:** boot-header and ramdisk verification,
  image size enforced ≤ 69,009,408 bytes (recovery partition size),
  prebuilt kernel/dtbo/dtb pinned by SHA256, vbmeta flags=3.

## Builds

GitHub Actions builds two manifest branches in parallel:

| Branch | Status |
| --- | --- |
| `android-12.1` | ✅ Primary — closest to the proven working build |
| `android-14.0` | 🧪 Experimental — newer base, EROFS userspace tools |

Download ready images from
[Releases](https://github.com/blonets/pbrp_exynos990/releases).

## Flashing

1. Keep a rollback OdinPack of your current recovery on your PC first.
2. From your current recovery: **Install → Install Image → Recovery
   partition**, then **Reboot → Recovery**. Do not touch vbmeta.
3. First test before anything else: decrypt `/data`, browse internal
   storage, copy/paste a small file.
4. Alternatively flash the OdinPack tar in Odin's **AP** slot
   with Auto Reboot off. Prerequisites: unlocked bootloader and
   vbmeta verification already disabled, otherwise the device will
   refuse the custom recovery.

## Known limitations

- `/data` decryption is configured but must be verified on-device;
  Android 16/17 and OneUI 8.5/9 decryption is not guaranteed until
  tested on such a ROM.
- Kernel has no SquashFS, dm-snapshot, or USB mass-storage gadget;
  those need a kernel rebuild.
- EROFS userspace tools (mkfs/fsck.erofs) are only in the
  android-14.0 build; kernel EROFS mounting works on both.

## Credits

- **Osama Abotmmaa ([@blonets](https://github.com/blonets))** — project
  owner, device testing, direction.
- **Muse** (Meta AI) — build system, feature hardening, CI, review.
- [PitchBlack Recovery Project](https://github.com/PitchBlackRecoveryProject)
  and [TeamWin (TWRP)](https://github.com/TeamWin) — recovery source.
- [benly-binh24](https://github.com/benly-binh24/twrp_exynos990) —
  Exynos990 device tree lineage.
- [ExtremeXT](https://github.com/ExtremeXT/990_upstream_v2) — kernel.
- mesazane (VulcanROM) — the proven homemade build this project
  preserves feature/decryption parity with.

Licensed under Apache License 2.0, following upstream projects.

---

<a id="العربية"></a>

# ريكفري PitchBlack (PBRP) — جالاكسي نوت 20 ألترا 5G (c2s)

ريكفري PitchBlack مخصص مبني من السورس لهاتف سامسونج جالاكسي نوت 20
ألترا 5G (SM-N986B / SM-N985F، الاسم الكودي **c2s**، معالج Exynos 990)،
بدعم EROFS وضغط F2FS وإعدادات فك تشفير كاملة.

> **بإشراف [أسامة أبو طماعة](https://github.com/blonets)**،
> وبُني ورُوجع بالتعاون مع **Muse** (مساعد Meta الذكي).

## المميزات

- **الكيرنل:** ExtremeKernel 4.19.325 — دعم EROFS + ZIP، ضغط F2FS،
  exFAT، NTFS، overlayfs، وتشفير نظام الملفات.
- **فك التشفير:** FBE + fscrypt policy 2 + فك تشفير metadata،
  مع مكتبات keymaster/gatekeeper.
- **الأدوات:** lptools/lpdump، magiskboot، resetprop، pigz، NTFS-3G،
  exFAT، parted، sgdisk، zip/tar، fastbootd، لقطات شاشة، دعم JPEG،
  نسخ احتياطية مشفرة، وكشاف.
- **USB:** إعدادات كاملة (adb / MTP / fastboot) من نسخة VulcanROM
  المجرّبة على الجهاز.
- **فحوصات أمان في البناء:** التحقق من هيدر البووت والرامديسك،
  حجم الصورة لا يتجاوز 69,009,408 بايت (حجم بارتيشن الريكفري)،
  تثبيت بصمات الكيرنل، وvbmeta بأعلام تعطيل التحقق.

## البناءات

يبني GitHub Actions فرعين بالتوازي:

| الفرع | الحالة |
| --- | --- |
| `android-12.1` | ✅ الأساسي — الأقرب للنسخة المجرّبة |
| `android-14.0` | 🧪 تجريبي — قاعدة أحدث وأدوات EROFS كاملة |

حمّل الصور الجاهزة من
[الإصدارات](https://github.com/blonets/pbrp_exynos990/releases).

## طريقة التفليش

1. احتفظ أولًا بحزمة رجوع (OdinPack) من ريكفريك الحالي على الكمبيوتر.
2. من الريكفري الحالي: **Install → Install Image → Recovery**،
   ثم **Reboot → Recovery**. لا تلمس vbmeta.
3. أول اختبار قبل أي شيء: فك تشفير البيانات، تصفح الذاكرة الداخلية،
   وانسخ ملفًا صغيرًا والصقه.
4. أو فلّش ملف OdinPack في خانة **AP** في Odin مع إيقاف إعادة
   التشغيل التلقائي. شروط مسبقة: بووتلودر مفتوح وتحقق vbmeta
   معطّل أصلًا، وإلا سيرفض الجهاز الريكفري المعدّل.

## حدود معروفة

- فك تشفير البيانات مضبوط لكنه يحتاج تحققًا على الجهاز؛ فك تشفير
  أندرويد 16/17 وOneUI 8.5/9 غير مضمون قبل التجربة على روم كهذا.
- الكيرنل لا يدعم SquashFS ولا dm-snapshot ولا USB mass storage؛
  هذه تحتاج إعادة بناء الكيرنل.
- أدوات EROFS في مساحة المستخدم موجودة في بناء android-14.0 فقط؛
  تركيب EROFS من الكيرنل يعمل في البناءين.

## الشكر والتقدير

- **أسامة أبو طماعة ([@blonets](https://github.com/blonets))** — صاحب
  المشروع وتجربة الجهاز والتوجيه.
- **Muse** (Meta AI) — نظام البناء وتقوية المميزات والمراجعة.
- مشروع PitchBlack Recovery وفريق TeamWin (TWRP) — سورس الريكفري.
- benly-binh24 — شجرة جهاز Exynos990.
- ExtremeXT — الكيرنل.
- mesazane (VulcanROM) — النسخة المجرّبة التي يحافظ هذا المشروع على
  مميزاتها وفك تشفيرها.

مرخّص تحت Apache License 2.0 تبعًا للمشاريع الأصلية.
