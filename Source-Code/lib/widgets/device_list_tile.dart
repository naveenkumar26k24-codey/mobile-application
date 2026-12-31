import 'package:flutter/material.dart';

import '../models/device_model.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import 'signal_strength_badge.dart';

class DeviceListTile extends StatelessWidget {
  const DeviceListTile({super.key, required this.device, this.onTap});

  final DeviceModel device;
  final VoidCallback? onTap;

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
        onTap: onTap ?? () => _showDeviceDetails(context, device),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        leading: CircleAvatar(
          backgroundColor: statusColor.withValues(alpha: 0.12),
          foregroundColor: statusColor,
          child: Icon(icon),
        ),
        title: Text(
          device.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(device.status),
        trailing: SignalStrengthBadge(signalDbm: device.signalDbm),
      ),
    );
  }
}

Future<void> _showDeviceDetails(BuildContext context, DeviceModel device) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: const Icon(Icons.devices_other_rounded),
      title: Text(device.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Device ID: ${device.id}'),
          const SizedBox(height: AppSpacing.small),
          Text('Type: ${device.kind.name}'),
          const SizedBox(height: AppSpacing.small),
          Text('Status: ${device.status}'),
          const SizedBox(height: AppSpacing.small),
          Text('Signal: ${device.signalLabel}'),
        ],
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}
