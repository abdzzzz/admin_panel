/// منتج من WooCommerce REST API v3 — parsing دفاعي لأن Woo يرجّع
/// الأسعار كنصوص وبعض الحقول قد تكون null أو غائبة.
class WooProduct {
  const WooProduct({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    required this.regularPrice,
    required this.stockStatus,
    this.stockQuantity,
    this.imageUrl,
    required this.categories,
    required this.permalink,
  });

  final int id;
  final String name;
  final String sku;
  final double? price;
  final double? regularPrice;
  final String stockStatus;
  final int? stockQuantity;
  final String? imageUrl;
  final List<String> categories;
  final String permalink;

  bool get inStock => stockStatus == 'instock';

  factory WooProduct.fromJson(Map<String, dynamic> json) {
    final images = json['images'];
    final categories = json['categories'];
    return WooProduct(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      sku: json['sku'] as String? ?? '',
      price: _parsePrice(json['price']),
      regularPrice: _parsePrice(json['regular_price']),
      stockStatus: json['stock_status'] as String? ?? 'instock',
      stockQuantity: (json['stock_quantity'] as num?)?.toInt(),
      imageUrl: (images is List && images.isNotEmpty)
          ? (images.first as Map<String, dynamic>)['src'] as String?
          : null,
      categories: (categories is List)
          ? categories
              .map((c) => (c as Map<String, dynamic>)['name'] as String? ?? '')
              .where((name) => name.isNotEmpty)
              .toList()
          : const [],
      permalink: json['permalink'] as String? ?? '',
    );
  }

  static double? _parsePrice(Object? raw) {
    if (raw == null) return null;
    if (raw is num) return raw.toDouble();
    if (raw is String && raw.isNotEmpty) return double.tryParse(raw);
    return null;
  }
}
