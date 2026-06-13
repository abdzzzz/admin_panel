import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../brand/brand_config.dart';

/// موارد هوية الشركة للـ PDF: شعار + خطوط عربية + ألوان.
/// تُحمَّل مرة واحدة وتُمرَّر لكل القوالب.
class BrandPdfTheme {
  const BrandPdfTheme({
    required this.brand,
    required this.logo,
    required this.regular,
    required this.medium,
    required this.bold,
    required this.primary,
    required this.secondary,
  });

  final BrandConfig brand;
  final pw.MemoryImage logo;
  final pw.Font regular;
  final pw.Font medium;
  final pw.Font bold;
  final PdfColor primary;
  final PdfColor secondary;

  static Future<BrandPdfTheme> load(BrandConfig brand) async {
    final logoData = await rootBundle.load(brand.logoAsset);
    final regular =
        pw.Font.ttf(await rootBundle.load('assets/fonts/Tajawal-Regular.ttf'));
    final medium =
        pw.Font.ttf(await rootBundle.load('assets/fonts/Tajawal-Medium.ttf'));
    final bold =
        pw.Font.ttf(await rootBundle.load('assets/fonts/Tajawal-Bold.ttf'));

    return BrandPdfTheme(
      brand: brand,
      logo: pw.MemoryImage(logoData.buffer.asUint8List()),
      regular: regular,
      medium: medium,
      bold: bold,
      primary: PdfColor.fromInt(brand.primary.toARGB32()),
      secondary: PdfColor.fromInt(brand.secondary.toARGB32()),
    );
  }

  pw.ThemeData get pageTheme => pw.ThemeData.withFont(
        base: regular,
        bold: bold,
      );
}
