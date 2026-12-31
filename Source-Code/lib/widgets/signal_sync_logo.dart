import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SignalSyncLogo extends StatelessWidget {
  const SignalSyncLogo({
    super.key,
    this.size = 88,
    this.backgroundColor,
    this.foregroundColor,
    this.signalColor,
  });

  final double size;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? signalColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = foregroundColor ?? colors.onPrimaryContainer;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? colors.primaryContainer,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(
          color: foreground.withValues(alpha: 0.16),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.health_and_safety_outlined,
            size: size * 0.66,
            color: foreground,
          ),
          Icon(
            Icons.graphic_eq,
            size: size * 0.34,
            color: signalColor ?? AppTheme.secondary,
          ),
        ],
      ),
    );
  }
}
