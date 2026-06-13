import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/brand/brand_config.dart';
import '../../../core/brand/brands.dart';
import '../models/woo_product.dart';

/// نتيجة صفحة منتجات مع إجمالي العدد من ترويسات WP.
class WooProductsPage {
  const WooProductsPage({
    required this.products,
    required this.totalPages,
    required this.total,
  });

  final List<WooProduct> products;
  final int totalPages;
  final int total;
}

/// عميل WooCommerce REST API v3 — المصادقة بمفاتيح consumer
/// كـ query params (صالح على HTTPS).
class WooClient {
  WooClient(BrandConfig brand)
      : _dio = Dio(
          BaseOptions(
            baseUrl: '${brand.wooBaseUrl}/wp-json/wc/v3',
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 30),
            queryParameters: {
              'consumer_key': brand.wooConsumerKey,
              'consumer_secret': brand.wooConsumerSecret,
            },
          ),
        );

  final Dio _dio;

  Future<WooProductsPage> fetchProducts({
    int page = 1,
    int perPage = 20,
    String? search,
  }) async {
    final response = await _dio.get<List<dynamic>>(
      '/products',
      queryParameters: {
        'page': page,
        'per_page': perPage,
        'status': 'publish',
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );

    final products = (response.data ?? const [])
        .map((item) => WooProduct.fromJson(item as Map<String, dynamic>))
        .toList();

    return WooProductsPage(
      products: products,
      totalPages:
          int.tryParse(response.headers.value('x-wp-totalpages') ?? '') ?? 1,
      total: int.tryParse(response.headers.value('x-wp-total') ?? '') ??
          products.length,
    );
  }
}

final wooClientProvider = Provider<WooClient>(
  (ref) => WooClient(ref.watch(brandProvider)),
);
