import 'package:flutter/material.dart';

import '../data/signal_sync_dummy_data.dart';
import '../widgets/device_list_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          _Header(colors: colors),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 700;
              if (wide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _NetworkCard(colors: colors)),
                    const SizedBox(width: 16),
                    Expanded(flex: 2, child: _SignalCard(colors: colors)),
                  ],
                );
              }
              return Column(
                children: [
                  _NetworkCard(colors: colors),
                  const SizedBox(height: 12),
                  _SignalCard(colors: colors),
                ],
              );
            },
          ),
          const SizedBox(height: 20),
          Text('Recent activity', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ...SignalSyncDummyData.devices.take(3).map(
                (device) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: DeviceListTile(device: device),
                ),
              ),
        ],
      ),
    );
  }
}
class _Header extends StatelessWidget {
  const _Header({required this.colors});

  final ColorScheme colors;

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
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 2),
              Text(
                'Good morning, Alex',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFF2E9B70).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(99),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: 8, color: Color(0xFF2E9B70)),
              SizedBox(width: 6),
              Text('Live', style: TextStyle(color: Color(0xFF2E9B70), fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(onPressed: () {}, icon: const Icon(Icons.notifications_outlined)),
      ],
    );
  }
}
class _NetworkCard extends StatelessWidget {
  const _NetworkCard({required this.colors});

  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.tertiary],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('NETWORK HEALTH', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700, letterSpacing: 0.8)),
          const Spacer(),
          const Text('Excellent', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('3 of 4 devices online', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: const LinearProgressIndicator(
              value: 0.96,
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
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Average signal', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: colors.onSurfaceVariant)),
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('-54', style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w800)),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8, left: 4),
                    child: Text('dBm', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(12, (index) {
                  const heights = [38.0, 48.0, 52.0, 44.0, 58.0, 64.0, 56.0, 72.0, 68.0, 76.0, 82.0, 88.0];
                  return Container(
                    width: 8,
                    height: heights[index],
                    decoration: BoxDecoration(
                      color: index > 8 ? colors.primary : colors.primaryContainer,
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
