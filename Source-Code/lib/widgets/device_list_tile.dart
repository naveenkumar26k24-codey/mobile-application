import 'package:flutter/material.dart';

import '../models/device_model.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import 'signal_strength_badge.dart';

class DeviceListTile extends StatelessWidget {
  const DeviceListTile({super.key, required this.device});

  final DeviceModel device;

  @override
  Widget build(BuildContext context) {
    final icon = switch (device.kind) {
      DeviceKind.sensor => Icons.sensors,
      DeviceKind.gateway => Icons.router,
      DeviceKind.tracker => Icons.directions_bike,
      DeviceKind.beacon => Icons.wifi_tethering,
    };
    final statusColor = device.isOnline
        ? AppTheme.successColor(context)
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        leading: CircleAvatar(
          backgroundColor: statusColor.withValues(alpha: 0.12),
          foregroundColor: statusColor,
          child: Icon(icon),
        ),
        title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(device.status),
        trailing: SignalStrengthBadge(signalDbm: device.signalDbm),
      ),
    );
  }
}
