import 'dart:ui';

/// هوية الشركة — كل ما يميّز شركة عن أخرى يمر من هنا.
/// التطبيق لا يقرأ اسمًا أو لونًا أو مفتاحًا من أي مكان آخر.
class BrandConfig {
  const BrandConfig({
    required this.id,
    required this.appNameAr,
    required this.appNameEn,
    required this.logoAsset,
    required this.logoDarkAsset,
    required this.primary,
    required this.secondary,
    required this.onPrimary,
    required this.companyNameAr,
    required this.companyNameEn,
    required this.phone,
    required this.address,
    required this.email,
    required this.website,
    required this.quotationPrefix,
    required this.invoicePrefix,
    required this.supabaseUrl,
    required this.supabaseAnonKey,
    required this.wooBaseUrl,
    required this.wooConsumerKey,
    required this.wooConsumerSecret,
  });

  /// 'techgate' أو 'fekra'
  final String id;

  final String appNameAr;
  final String appNameEn;

  final String logoAsset;
  final String logoDarkAsset;

  // لوحة الألوان
  final Color primary;
  final Color secondary;
  final Color onPrimary;

  // بيانات ترويسة المستندات (فواتير/عروض أسعار)
  final String companyNameAr;
  final String companyNameEn;
  final String phone;
  final String address;
  final String email;
  final String website;

  // بادئات ترقيم المستندات
  final String quotationPrefix;
  final String invoicePrefix;

  // الخلفيات (تُحقن من env وقت البناء — ليست ثوابت في الكود)
  final String supabaseUrl;
  final String supabaseAnonKey;
  final String wooBaseUrl;
  final String wooConsumerKey;
  final String wooConsumerSecret;
}
