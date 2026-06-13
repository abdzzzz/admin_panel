import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/woo_client.dart';
import '../models/woo_product.dart';

class ProductsState {
  const ProductsState({
    required this.products,
    required this.page,
    required this.totalPages,
    required this.loadingMore,
  });

  final List<WooProduct> products;
  final int page;
  final int totalPages;
  final bool loadingMore;

  bool get hasMore => page < totalPages;

  ProductsState copyWith({
    List<WooProduct>? products,
    int? page,
    int? totalPages,
    bool? loadingMore,
  }) =>
      ProductsState(
        products: products ?? this.products,
        page: page ?? this.page,
        totalPages: totalPages ?? this.totalPages,
        loadingMore: loadingMore ?? this.loadingMore,
      );
}

/// تحميل المنتجات مع بحث وصفحات متتالية (infinite scroll).
class ProductsController extends AsyncNotifier<ProductsState> {
  String _search = '';

  @override
  Future<ProductsState> build() => _fetchFirstPage();

  Future<ProductsState> _fetchFirstPage() async {
    final page = await ref.read(wooClientProvider).fetchProducts(
          page: 1,
          search: _search,
        );
    return ProductsState(
      products: page.products,
      page: 1,
      totalPages: page.totalPages,
      loadingMore: false,
    );
  }

  Future<void> search(String query) async {
    _search = query;
    state = const AsyncLoading();
    state = await AsyncValue.guard(_fetchFirstPage);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(_fetchFirstPage);
  }

  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.loadingMore) return;

    state = AsyncData(current.copyWith(loadingMore: true));
    try {
      final next = await ref.read(wooClientProvider).fetchProducts(
            page: current.page + 1,
            search: _search,
          );
      state = AsyncData(current.copyWith(
        products: [...current.products, ...next.products],
        page: current.page + 1,
        totalPages: next.totalPages,
        loadingMore: false,
      ));
    } catch (_) {
      state = AsyncData(current.copyWith(loadingMore: false));
    }
  }
}

final productsControllerProvider =
    AsyncNotifierProvider<ProductsController, ProductsState>(
  ProductsController.new,
);
