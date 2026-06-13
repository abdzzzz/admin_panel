import 'package:control_center/core/brand/brands.dart';
import 'package:control_center/core/pdf/doc_number.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('brandById', () {
    test('returns Fekra for fekra id', () {
      final brand = brandById('fekra');
      expect(brand.id, 'fekra');
      expect(brand.appNameAr, 'فكرة');
      expect(brand.quotationPrefix, 'FK-Q');
      expect(brand.invoicePrefix, 'FK-INV');
    });

    test('returns TechGate for techgate id', () {
      final brand = brandById('techgate');
      expect(brand.id, 'techgate');
      expect(brand.appNameAr, 'بوابة التكنولوجيا');
      expect(brand.quotationPrefix, 'TG-Q');
      expect(brand.invoicePrefix, 'TG-INV');
    });

    test('falls back to TechGate for unknown id', () {
      expect(brandById('unknown').id, 'techgate');
    });

    test('brands share the WooCommerce store but differ in identity', () {
      expect(techgateBrand.wooBaseUrl, fekraBrand.wooBaseUrl);
      expect(techgateBrand.primary, isNot(fekraBrand.primary));
      expect(techgateBrand.companyNameAr, isNot(fekraBrand.companyNameAr));
    });
  });

  group('formatDocNumber', () {
    test('formats with prefix, year, and padded sequence', () {
      expect(formatDocNumber('TG-Q', 2026, 1), 'TG-Q-2026-0001');
      expect(formatDocNumber('FK-INV', 2026, 42), 'FK-INV-2026-0042');
      expect(formatDocNumber('FK-Q', 2026, 12345), 'FK-Q-2026-12345');
    });
  });
}
