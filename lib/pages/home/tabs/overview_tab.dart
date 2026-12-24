import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../config/extensions.dart';
import '../../../providers/providers.dart';
import '../../../router/app_router.dart';
import '../../../widgets/common/section_list_card.dart';

class OverviewTab extends HookConsumerWidget {
  const OverviewTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider);
    final activeSalon = ref.watch(activeSalonProvider).valueOrNull;
    final currency = ref.watch(activeCurrencyProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SajhaBook'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push(AppRoutes.settings),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          SectionListCard(
            title: 'Active Workspace',
            children: <Widget>[
              Text(
                activeSalon != null
                    ? '${activeSalon.name} (${activeSalon.country}) · Currency: $currency (${currencySymbolFor(currency)})'
                    : session?.activeSalonId?.isNotEmpty == true
                        ? 'Business ID: ${session!.activeSalonId} · Currency: $currency (${currencySymbolFor(currency)})'
                        : 'No business selected yet',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 12),
          SectionListCard(
            title: 'Quick Actions',
            children: <Widget>[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: () => ref.read(homeTabProvider.notifier).setTab(1),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('New Booking'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => context.push(AppRoutes.invoices),
                    icon: const Icon(Icons.receipt_long_outlined),
                    label: const Text('Invoices'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
