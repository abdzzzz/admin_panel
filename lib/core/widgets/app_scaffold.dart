import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/generated/app_localizations.dart';
import '../brand/brands.dart';
import '../theme/theme_mode_controller.dart';
import 'responsive.dart';

/// هيكل التطبيق: sidebar دائم على الديسكتوب، drawer على الموبايل.
class AppScaffold extends ConsumerWidget {
  const AppScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDesktop = Responsive.isDesktop(context);
    final brand = ref.watch(brandProvider);
    final l10n = AppLocalizations.of(context)!;

    final sideMenu = _SideMenu(currentPath: GoRouterState.of(context).uri.path);

    if (isDesktop) {
      return Scaffold(
        body: Row(
          children: [
            SizedBox(width: 260, child: sideMenu),
            Expanded(child: child),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(brand.appNameAr),
        actions: [
          IconButton(
            tooltip: l10n.darkMode,
            icon: const Icon(Icons.brightness_6_outlined),
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
          ),
        ],
      ),
      drawer: Drawer(child: sideMenu),
      body: child,
    );
  }
}

class _SideMenu extends ConsumerWidget {
  const _SideMenu({required this.currentPath});

  final String currentPath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brand = ref.watch(brandProvider);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final menuBackground = theme.brightness == Brightness.dark
        ? const Color(0xFF1A1A1A)
        : brand.secondary;

    return Material(
      color: menuBackground,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Image.asset(brand.logoAsset, width: 44, height: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      brand.appNameAr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white24, height: 1),
            const SizedBox(height: 8),
            _MenuItem(
              icon: Icons.home_outlined,
              label: l10n.dashboard,
              path: '/dashboard',
              currentPath: currentPath,
            ),
            _MenuItem(
              icon: Icons.shopping_bag_outlined,
              label: l10n.products,
              path: '/products',
              currentPath: currentPath,
            ),
            _MenuItem(
              icon: Icons.description_outlined,
              label: l10n.quotationDemo,
              path: '/quotation-demo',
              currentPath: currentPath,
            ),
            _MenuItem(
              icon: Icons.settings_outlined,
              label: l10n.settings,
              path: '/settings',
              currentPath: currentPath,
            ),
            const Spacer(),
            SwitchListTile(
              value: Theme.of(context).brightness == Brightness.dark,
              onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(),
              title: Text(
                l10n.darkMode,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              secondary:
                  const Icon(Icons.brightness_6_outlined, color: Colors.white70),
              activeTrackColor: brand.primary,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.path,
    required this.currentPath,
  });

  final IconData icon;
  final String label;
  final String path;
  final String currentPath;

  @override
  Widget build(BuildContext context) {
    final selected = currentPath.startsWith(path);
    final primary = Theme.of(context).colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        leading: Icon(icon, color: selected ? primary : Colors.white70),
        title: Text(
          label,
          style: TextStyle(
            color: selected ? primary : Colors.white,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        selected: selected,
        selectedTileColor: primary.withValues(alpha: 0.12),
        onTap: () {
          // اقفل الـ drawer على الموبايل قبل التنقل
          if (Scaffold.maybeOf(context)?.isDrawerOpen ?? false) {
            Navigator.of(context).pop();
          }
          context.go(path);
        },
      ),
    );
  }
}
