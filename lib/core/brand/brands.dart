import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../env/env.dart';
import 'brand_config.dart';

const techgateBrand = BrandConfig(
  id: 'techgate',
  appNameAr: 'بوابة التكنولوجيا',
  appNameEn: 'TechGate',
  logoAsset: 'assets/brands/techgate/logo.png',
  logoDarkAsset: 'assets/brands/techgate/logo_dark.png',
  primary: Color(0xFFFF6A00),
  secondary: Color(0xFF111111),
  onPrimary: Color(0xFFFFFFFF),
  companyNameAr: 'شركة بوابة التكنولوجيا',
  companyNameEn: 'TechGate Ltd.',
  phone: '+218 91 000 0000',
  address: 'طرابلس، ليبيا',
  email: 'info@techgate.ly',
  website: 'techgate.ly',
  quotationPrefix: 'TG-Q',
  invoicePrefix: 'TG-INV',
  supabaseUrl: Env.supabaseUrl,
  supabaseAnonKey: Env.supabaseAnonKey,
  wooBaseUrl: Env.wooBaseUrl,
  wooConsumerKey: Env.wooConsumerKey,
  wooConsumerSecret: Env.wooConsumerSecret,
);

const fekraBrand = BrandConfig(
  id: 'fekra',
  appNameAr: 'فكرة',
  appNameEn: 'Fekra',
  logoAsset: 'assets/brands/fekra/logo.png',
  logoDarkAsset: 'assets/brands/fekra/logo_dark.png',
  primary: Color(0xFF4CAF2A),
  secondary: Color(0xFF1B430E),
  onPrimary: Color(0xFFFFFFFF),
  companyNameAr: 'شركة فكرة',
  companyNameEn: 'Fekra Co.',
  phone: '+218 91 000 0000',
  address: 'طرابلس، ليبيا',
  email: 'info@fekra.ly',
  website: 'fekra.ly',
  quotationPrefix: 'FK-Q',
  invoicePrefix: 'FK-INV',
  supabaseUrl: Env.supabaseUrl,
  supabaseAnonKey: Env.supabaseAnonKey,
  wooBaseUrl: Env.wooBaseUrl,
  wooConsumerKey: Env.wooConsumerKey,
  wooConsumerSecret: Env.wooConsumerSecret,
);

const _brandId = String.fromEnvironment('BRAND', defaultValue: 'techgate');

/// اختيار الهوية حسب معرّفها — يستعمله selector وقت البناء والاختبارات.
BrandConfig brandById(String id) => switch (id) {
      'fekra' => fekraBrand,
      _ => techgateBrand,
    };

/// الهوية المختارة وقت البناء عبر --dart-define=BRAND=techgate|fekra
final activeBrand = brandById(_brandId);

/// مزوّد الهوية — تقدر الاختبارات تعمل override عليه لتجربة هوية أخرى.
final brandProvider = Provider<BrandConfig>((ref) => activeBrand);
