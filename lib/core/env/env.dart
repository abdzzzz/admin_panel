/// أسرار البيئة — تُمرَّر وقت البناء عبر:
///   `--dart-define-from-file=env/<brand>.env.json`
/// لا تُكتب أي قيمة سرية هنا أو في أي ملف ملتزم به في git.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const wooBaseUrl = String.fromEnvironment(
    'WOO_BASE_URL',
    defaultValue: 'https://techgate.ly',
  );
  static const wooConsumerKey = String.fromEnvironment('WOO_CONSUMER_KEY');
  static const wooConsumerSecret = String.fromEnvironment('WOO_CONSUMER_SECRET');

  /// أسماء المتغيرات الناقصة — فارغة يعني التهيئة سليمة.
  static List<String> get missing => [
        if (supabaseUrl.isEmpty) 'SUPABASE_URL',
        if (supabaseAnonKey.isEmpty) 'SUPABASE_ANON_KEY',
        if (wooConsumerKey.isEmpty) 'WOO_CONSUMER_KEY',
        if (wooConsumerSecret.isEmpty) 'WOO_CONSUMER_SECRET',
      ];
}
