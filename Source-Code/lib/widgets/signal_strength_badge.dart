import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

class SignalStrengthBadge extends StatelessWidget {
  const SignalStrengthBadge({super.key, required this.signalDbm});

  final int signalDbm;

  @override
  Widget build(BuildContext context) {
    final color = signalDbm >= -60
        ? AppTheme.successColor(context)
        : signalDbm >= -75
            ? AppTheme.warningColor(context)
            : Theme.of(context).colorScheme.error;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium,
        vertical: AppSpacing.small,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$signalDbm dBm',
        style: TextStyle(color: color, fontWeight: FontWeight.w800),
      ),
    );
  }
}
