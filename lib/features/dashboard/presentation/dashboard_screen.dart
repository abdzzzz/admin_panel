import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/brand/brands.dart';
import '../../../l10n/generated/app_localizations.dart';

/// لوحة رئيسية مبدئية — البطاقات الفعلية (مبيعات/فواتير/مشاريع) تأتي في المراحل القادمة.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brand = ref.watch(brandProvider);
    final l10n = AppLocalizations.of(context)!;

    final placeholders = [
      (Icons.bar_chart_outlined, 'المبيعات'),
      (Icons.receipt_long_outlined, 'الفواتير'),
      (Icons.work_outline, 'المشاريع'),
      (Icons.person_outline, 'العملاء'),
    ];

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.welcome(brand.appNameAr),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 900
                    ? 4
                    : constraints.maxWidth > 600
                        ? 2
                        : 1;
                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.8,
                  children: [
                    for (final (icon, title) in placeholders)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(icon,
                                  color: Theme.of(context).colorScheme.primary),
                              const Spacer(),
                              Text(title,
                                  style:
                                      Theme.of(context).textTheme.titleMedium),
                              Text(l10n.comingSoon,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(color: Colors.grey)),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
