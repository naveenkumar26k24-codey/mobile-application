import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../models/metric_model.dart';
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
        MetricKind.uptime => (Icons.check_circle_outline, const Color(0xFF2E9B70)),
        MetricKind.messages => (Icons.swap_vert, colors.primary),
        MetricKind.latency => (Icons.speed_outlined, const Color(0xFFE59A45)),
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
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const AppPageHeader(title: 'Analytics'),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= 700) {
                return Row(
                  children: metricCards
                      .map(
                        (card) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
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
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.25,
                children: metricCards,
              );
            },
          ),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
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
                  const SizedBox(height: 24),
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
