import 'package:flutter/material.dart';

import '../brand/brand_config.dart';

/// يبني ثيم كامل (فاتح أو داكن) من لوحة ألوان الشركة.
/// fromSeed يعطي لوحة M3 متكاملة، وcopyWith يثبّت ألوان الشركة الفعلية.
ThemeData buildTheme(BrandConfig brand, Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: brand.primary,
    brightness: brightness,
  ).copyWith(
    primary: brand.primary,
    onPrimary: brand.onPrimary,
    secondary: isDark ? brand.primary : brand.secondary,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'Tajawal',
    scaffoldBackgroundColor:
        isDark ? const Color(0xFF121212) : const Color(0xFFF7F7F7),
    appBarTheme: AppBarTheme(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : brand.secondary,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: brand.primary,
        foregroundColor: brand.onPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: brand.primary, width: 2),
      ),
      filled: true,
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: isDark ? const Color(0xFF1A1A1A) : brand.secondary,
    ),
    listTileTheme: const ListTileThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
    ),
  );
}
