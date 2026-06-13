import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../brand/brand_config.dart';

/// تهيئة Supabase بعناوين الشركة المختارة — كل شركة instance منفصل على الـ VPS.
Future<void> initSupabase(BrandConfig brand) async {
  await Supabase.initialize(
    url: brand.supabaseUrl,
    // self-hosted instances تستعمل anon key التقليدي وليس publishable key
    // ignore: deprecated_member_use
    anonKey: brand.supabaseAnonKey,
  );
}

final supabaseProvider = Provider<SupabaseClient>(
  (ref) => Supabase.instance.client,
);
