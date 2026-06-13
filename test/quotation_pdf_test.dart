import 'package:control_center/core/brand/brands.dart';
import 'package:control_center/core/pdf/brand_pdf_theme.dart';
import 'package:control_center/core/pdf/templates/quotation_template.dart';
import 'package:control_center/features/documents/models/quotation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final sample = Quotation(
    number: 'X-Q-2026-0001',
    date: DateTime(2026, 6, 12),
    customerName: 'عميل تجريبي',
    customerPhone: '+218 91 000 0000',
    items: const [
      QuotationItem(description: 'بند أول', quantity: 2, unitPrice: 100),
      QuotationItem(description: 'بند ثاني', quantity: 1, unitPrice: 50.5),
    ],
    discount: 10,
    notes: 'ملاحظة تجريبية',
  );

  test('totals are computed correctly', () {
    expect(sample.subtotal, 250.5);
    expect(sample.total, 240.5);
  });

  for (final brand in [techgateBrand, fekraBrand]) {
    test('quotation PDF renders for ${brand.id}', () async {
      final theme = await BrandPdfTheme.load(brand);
      final bytes = await QuotationTemplate().build(theme, sample);
      expect(bytes, isNotEmpty);
      // ملف PDF صالح يبدأ بـ %PDF
      expect(String.fromCharCodes(bytes.take(4)), '%PDF');
    });
  }
}
