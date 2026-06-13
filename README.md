# Control Center

تطبيق إدارة الشركة (ERP مبسّط) لشركتي **TechGate** و**فكرة** من **كود واحد** عبر نظام هوية (white-label).
كل شركة لها اسمها وشعارها وألوانها وقاعدة بياناتها المنفصلة — لكن نفس الكود ونفس الكتالوج (WooCommerce).

Flutter (iPhone + macOS + Web) · Supabase (self-hosted على VPS) · WooCommerce (كتالوج للقراءة فقط).

---

## الهويتان

| | TechGate | فكرة |
|---|---|---|
| المعرّف (`BRAND`) | `techgate` | `fekra` |
| الألوان | برتقالي / أسود | أخضر زرعي / أبيض |
| البادئة | `TG-Q` / `TG-INV` | `FK-Q` / `FK-INV` |
| Supabase | instance خاص بـ TechGate | instance خاص بفكرة |
| WooCommerce | نفس متجر techgate.ly (مفاتيح خاصة) | نفس المتجر (مفاتيح خاصة) |

اختيار الهوية وقت البناء عبر `--dart-define=BRAND=techgate|fekra`. كل ما يميّز شركة عن أخرى محصور في
`lib/core/brand/brand_config.dart` و`lib/core/brand/brands.dart`.

## ما المنجز في مرحلة الأساس

- نظام الهوية (BrandConfig) — قلب التصميم.
- ثيم فاتح/داكن مولّد من ألوان كل شركة، عربي RTL أولًا (خط Tajawal).
- هيكل التطبيق: تسجيل دخول (Supabase) + قائمة جانبية + لوحة رئيسية + إعدادات.
- محرك قوالب PDF يقرأ من الهوية + قالب عرض سعر عربي شغّال (نفس القالب يطلع بألوان وشعار أي شركة).
- شاشة منتجات WooCommerce (قراءة فقط) مع بحث وصفحات متتالية.

## الإعداد

1. **Flutter 3.3+** (Dart 3). تأكد: `flutter --version`.
2. جهّز ملفات الأسرار لكل شركة (لا تُرفع إلى git):
   ```bash
   cp env/techgate.env.example.json env/techgate.env.json
   cp env/fekra.env.example.json    env/fekra.env.json
   # ثم عدّل القيم: SUPABASE_URL, SUPABASE_ANON_KEY, WOO_CONSUMER_KEY, WOO_CONSUMER_SECRET
   ```
3. `flutter pub get`

## التشغيل

```bash
# TechGate (الافتراضي macOS، أو مرّر الجهاز: chrome / ios …)
tool/run_techgate.sh
tool/run_techgate.sh chrome

# فكرة
tool/run_fekra.sh
tool/run_fekra.sh chrome
```

أو يدويًا:
```bash
flutter run -d macos \
  --dart-define=BRAND=fekra \
  --dart-define-from-file=env/fekra.env.json
```

## قاعدة البيانات (Supabase)

العزل بين الشركتين **فيزيائي**: كل شركة Supabase instance منفصل على الـ VPS. لا يوجد عمود `company_id`.
نفس ملف الـ migration يُطبَّق على القاعدتين كما هو:

```bash
psql "$TECHGATE_DB_URL" -f supabase/migrations/0001_foundation.sql
psql "$FEKRA_DB_URL"    -f supabase/migrations/0001_foundation.sql
```

## الاختبار والتحقق

```bash
flutter analyze              # يجب أن يكون نظيفًا
flutter test                 # وحدات: الهوية + PDF للهويتين + parsing منتجات Woo
flutter build web --dart-define=BRAND=techgate --dart-define-from-file=env/techgate.env.json
flutter build web --dart-define=BRAND=fekra    --dart-define-from-file=env/fekra.env.json
```

شغّل بـ `BRAND=techgate` ثم `BRAND=fekra` ولاحظ تغيّر الألوان والشعار واسم الشركة و PDF عرض السعر —
**بدون تغيير سطر كود واحد**.

## البنية

```
lib/
├── main.dart · app.dart          # الإقلاع + MaterialApp (RTL, themes, router)
├── core/
│   ├── brand/                    # BrandConfig + الهويتان + selector  ← قلب النظام
│   ├── env/                      # أسرار البيئة (dart-define)
│   ├── theme/                    # ثيم مولّد من الألوان + وضع ليلي
│   ├── supabase/ · network/      # عملاء الخلفية
│   ├── pdf/                      # محرك القوالب + قالب عرض السعر
│   ├── router/ · widgets/        # go_router + الهيكل (sidebar/drawer)
├── features/
│   ├── auth/ dashboard/ catalog/ documents/ settings/
└── l10n/                         # عربي + إنجليزي
```

## المراحل القادمة

CRM · عروض/فواتير · دفعات/ذمم · مشاريع/زيارات · محاسبة/تقارير · واتساب/قوالب — تُضاف كل واحدة
كـ `features/<x>/` جديد دون المساس بالباقي.

## ملاحظات

- **CORS:** قد لا يعمل كتالوج WooCommerce على الويب (Chrome) إن لم يضف المتجر ترويسات CORS لـ `wp-json` —
  يعمل على macOS/iOS بلا مشاكل. الحل لاحقًا: proxy عبر Supabase Edge Function.
- **مفاتيح Woo** للقراءة فقط (read-only) لأنها قابلة للاستخراج من أي binary.
