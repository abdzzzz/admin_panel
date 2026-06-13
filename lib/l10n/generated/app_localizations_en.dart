// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get dashboard => 'Dashboard';

  @override
  String get products => 'Products';

  @override
  String get quotationDemo => 'Sample Quotation';

  @override
  String get settings => 'Settings';

  @override
  String get login => 'Login';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signOut => 'Sign out';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get companyInfo => 'Company info';

  @override
  String welcome(String appName) {
    return 'Welcome to $appName';
  }

  @override
  String get emailRequired => 'Enter your email';

  @override
  String get passwordRequired => 'Enter your password';

  @override
  String get loginFailed => 'Login failed — check your credentials';

  @override
  String get searchProducts => 'Search products…';

  @override
  String get noProducts => 'No products found';

  @override
  String get retry => 'Retry';

  @override
  String get loadError => 'Failed to load';

  @override
  String get phone => 'Phone';

  @override
  String get address => 'Address';

  @override
  String get website => 'Website';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get envMissingTitle => 'Missing environment configuration';

  @override
  String get envMissingBody =>
      'Run the app with --dart-define-from-file=env/<brand>.env.json. Missing variables:';
}
