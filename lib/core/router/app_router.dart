import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/catalog/presentation/products_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/documents/presentation/quotation_preview_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../widgets/app_scaffold.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // إعادة تقييم redirect عند أي تغيّر في حالة المصادقة
  final refreshListenable = _ProviderListenable(ref, isSignedInProvider);
  ref.onDispose(refreshListenable.dispose);

  return GoRouter(
    initialLocation: '/dashboard',
    refreshListenable: refreshListenable,
    redirect: (context, state) {
      final signedIn = ref.read(isSignedInProvider);
      final loggingIn = state.uri.path == '/login';
      if (!signedIn && !loggingIn) return '/login';
      if (signedIn && loggingIn) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      ShellRoute(
        builder: (context, state, child) => AppScaffold(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/products',
            builder: (context, state) => const ProductsScreen(),
          ),
          GoRoute(
            path: '/quotation-demo',
            builder: (context, state) => const QuotationPreviewScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});

/// يحوّل provider إلى Listenable يسمعه GoRouter لإعادة تقييم redirect.
class _ProviderListenable<T> extends ChangeNotifier {
  _ProviderListenable(Ref ref, ProviderListenable<T> provider) {
    ref.listen<T>(provider, (_, __) => notifyListeners());
  }
}
