import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../models/metric_model.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/app_page_header.dart';
import '../widgets/metric_card.dart';
import '../widgets/signal_history_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final metricCards = SignalSyncDummyData.metrics.map((metric) {
      final (icon, color) = switch (metric.kind) {
        MetricKind.uptime => (Icons.check_circle_outline, AppTheme.successColor(context)),
        MetricKind.messages => (Icons.swap_vert, colors.primary),
        MetricKind.latency => (Icons.speed_outlined, AppTheme.warningColor(context)),
      };
      return MetricCard(
        label: metric.label,
        value: metric.value,
        icon: icon,
        color: color,
      );
    }).toList();

    return SafeArea(
      child: ListView(
        padding: AppSpacing.pageInsets,
        children: [
          const AppPageHeader(title: 'Analytics'),
          const SizedBox(height: AppSpacing.large),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 700) {
                return Row(
                  children: metricCards
                      .map(
                        (card) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: AppSpacing.small),
                            child: card,
                          ),
                        ),
                      )
                      .toList(),
                );
              }
              return GridView.count(
                crossAxisCount: constraints.maxWidth >= 480 ? 3 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.small,
                crossAxisSpacing: AppSpacing.small,
                childAspectRatio: 1.25,
                children: metricCards,
              );
            },
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Signal strength',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  Text(
                    'Last 24 hours',
                    style: TextStyle(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: AppSpacing.xxLarge),
                  const SignalHistoryChart(values: SignalSyncDummyData.signalHistory),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
