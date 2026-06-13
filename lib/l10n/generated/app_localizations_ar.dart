// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get dashboard => 'الرئيسية';

  @override
  String get products => 'المنتجات';

  @override
  String get quotationDemo => 'عرض سعر تجريبي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'دخول';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get darkMode => 'الوضع الليلي';

  @override
  String get companyInfo => 'بيانات الشركة';

  @override
  String welcome(String appName) {
    return 'مرحبًا بك في $appName';
  }

  @override
  String get emailRequired => 'أدخل البريد الإلكتروني';

  @override
  String get passwordRequired => 'أدخل كلمة المرور';

  @override
  String get loginFailed => 'فشل تسجيل الدخول — تأكد من البيانات';

  @override
  String get searchProducts => 'ابحث في المنتجات…';

  @override
  String get noProducts => 'لا توجد منتجات';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loadError => 'حدث خطأ أثناء التحميل';

  @override
  String get phone => 'الهاتف';

  @override
  String get address => 'العنوان';

  @override
  String get website => 'الموقع';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get envMissingTitle => 'إعدادات البيئة ناقصة';

  @override
  String get envMissingBody =>
      'شغّل التطبيق بـ --dart-define-from-file=env/<brand>.env.json. المتغيرات الناقصة:';
}
