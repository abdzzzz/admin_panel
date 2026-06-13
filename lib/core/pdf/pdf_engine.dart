import 'dart:typed_data';

import 'package:pdf/widgets.dart' as pw;

import 'brand_pdf_theme.dart';

/// كل قالب مستند هو دالة نقية من (هوية الشركة + بيانات المستند).
/// تشغيل نفس القالب بهوية مختلفة = مستند بألوان وشعار واسم الشركة الأخرى.
abstract class DocumentTemplate<T> {
  Future<Uint8List> build(BrandPdfTheme theme, T data);
}

/// ترويسة موحّدة لكل المستندات: شعار + اسم الشركة + بيانات التواصل.
pw.Widget buildBrandHeader(BrandPdfTheme theme, String documentTitle) {
  final brand = theme.brand;
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.stretch,
    children: [
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Row(
            children: [
              pw.Image(theme.logo, width: 52, height: 52),
              pw.SizedBox(width: 12),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    brand.companyNameAr,
                    style: pw.TextStyle(
                      font: theme.bold,
                      fontSize: 16,
                      color: theme.secondary,
                    ),
                  ),
                  pw.Text(
                    brand.companyNameEn,
                    style: pw.TextStyle(font: theme.regular, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(brand.phone,
                  style: pw.TextStyle(font: theme.regular, fontSize: 9)),
              pw.Text(brand.email,
                  style: pw.TextStyle(font: theme.regular, fontSize: 9)),
              pw.Text(brand.address,
                  style: pw.TextStyle(font: theme.regular, fontSize: 9)),
            ],
          ),
        ],
      ),
      pw.SizedBox(height: 12),
      pw.Container(height: 2.5, color: theme.primary),
      pw.SizedBox(height: 10),
      pw.Text(
        documentTitle,
        style: pw.TextStyle(
          font: theme.bold,
          fontSize: 18,
          color: theme.primary,
        ),
        textAlign: pw.TextAlign.center,
      ),
      pw.SizedBox(height: 8),
    ],
  );
}

/// تذييل موحّد: الموقع + ترقيم الصفحات.
pw.Widget buildBrandFooter(BrandPdfTheme theme, pw.Context context) {
  return pw.Column(
    children: [
      pw.Container(height: 1, color: theme.primary),
      pw.SizedBox(height: 6),
      pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            theme.brand.website,
            style: pw.TextStyle(font: theme.regular, fontSize: 8),
          ),
          pw.Text(
            '${context.pageNumber} / ${context.pagesCount}',
            style: pw.TextStyle(font: theme.regular, fontSize: 8),
          ),
        ],
      ),
    ],
  );
}
