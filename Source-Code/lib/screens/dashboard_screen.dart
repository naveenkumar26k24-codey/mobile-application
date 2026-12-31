import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../models/user_role.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/device_list_tile.dart';
import 'notification_center_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: AppSpacing.pageInsets,
        children: [
          _Header(
            colors: colors,
            onNotifications: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const NotificationCenterScreen(role: UserRole.citizen),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.xLarge),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 700;
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(flex: 3, child: _NetworkCard()),
                    const SizedBox(width: AppSpacing.large),
                    Expanded(flex: 2, child: _SignalCard(colors: colors)),
                  ],
                );
              }
              return Column(
                children: [
                  const _NetworkCard(),
                  const SizedBox(height: AppSpacing.medium),
                  _SignalCard(colors: colors),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xLarge),
          Text(
            'Recent activity',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.medium),
          ...SignalSyncDummyData.devices
              .take(3)
              .map(
                (device) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.small),
                  child: DeviceListTile(device: device),
                ),
              ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.colors, required this.onNotifications});

  final ColorScheme colors;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SignalSync',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(
                'Public safety network',
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.medium,
            vertical: AppSpacing.small,
          ),
          decoration: BoxDecoration(
            color: AppTheme.successColor(context).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(AppTheme.radius),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: 16,
                color: AppTheme.successColor(context),
              ),
              SizedBox(width: AppSpacing.xSmall),
              Text(
                'Live',
                style: TextStyle(
                  color: AppTheme.successColor(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.small),
        IconButton.filledTonal(
          key: const ValueKey('generic-notifications-button'),
          tooltip: 'Notifications',
          onPressed: onNotifications,
          icon: const Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }
}

class _NetworkCard extends StatelessWidget {
  const _NetworkCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      padding: const EdgeInsets.all(AppSpacing.xxLarge),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primary, AppTheme.secondary],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.health_and_safety_outlined,
                color: Colors.white,
                size: 18,
              ),
              SizedBox(width: AppSpacing.small),
              Text(
                'NETWORK STATUS',
                style: TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Text(
            'Monitoring',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xSmall),
          const Text(
            '3 of 4 devices online',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: AppSpacing.medium),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: const LinearProgressIndicator(
              value: 0.75,
              minHeight: 7,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignalCard extends StatelessWidget {
  const _SignalCard({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: SizedBox(
        height: 210,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Average signal',
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '-54',
                    style: Theme.of(context).textTheme.displaySmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8, left: 4),
                    child: Text(
                      'dBm',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.medium),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(12, (index) {
                  const heights = [
                    38.0,
                    48.0,
                    52.0,
                    44.0,
                    58.0,
                    64.0,
                    56.0,
                    72.0,
                    68.0,
                    76.0,
                    82.0,
                    88.0,
                  ];
                  return Container(
                    width: 8,
                    height: heights[index],
                    decoration: BoxDecoration(
                      color: index > 8
                          ? colors.primary
                          : colors.primaryContainer,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
