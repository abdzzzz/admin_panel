import 'package:control_center/features/catalog/models/woo_product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses a typical WooCommerce product payload', () {
    final product = WooProduct.fromJson({
      'id': 123,
      'name': 'كاميرا مراقبة 4MP',
      'sku': 'CAM-4MP-01',
      'price': '320.00',
      'regular_price': '350.00',
      'stock_status': 'instock',
      'stock_quantity': 14,
      'permalink': 'https://techgate.ly/product/cam-4mp',
      'images': [
        {'src': 'https://techgate.ly/wp-content/uploads/cam.jpg'},
      ],
      'categories': [
        {'id': 9, 'name': 'كاميرات'},
        {'id': 12, 'name': 'مراقبة'},
      ],
    });

    expect(product.id, 123);
    expect(product.name, 'كاميرا مراقبة 4MP');
    expect(product.sku, 'CAM-4MP-01');
    expect(product.price, 320.0);
    expect(product.regularPrice, 350.0);
    expect(product.inStock, isTrue);
    expect(product.stockQuantity, 14);
    expect(product.imageUrl, 'https://techgate.ly/wp-content/uploads/cam.jpg');
    expect(product.categories, ['كاميرات', 'مراقبة']);
  });

  test('survives empty price, missing images, and nulls', () {
    final product = WooProduct.fromJson({
      'id': 5,
      'name': 'منتج بدون سعر',
      'price': '',
      'regular_price': null,
      'images': [],
    });

    expect(product.price, isNull);
    expect(product.regularPrice, isNull);
    expect(product.imageUrl, isNull);
    expect(product.sku, '');
    expect(product.categories, isEmpty);
    expect(product.inStock, isTrue);
  });
}
