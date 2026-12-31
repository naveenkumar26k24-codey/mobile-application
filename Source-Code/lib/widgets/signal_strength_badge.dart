import 'package:flutter/material.dart';

class SignalStrengthBadge extends StatelessWidget {
  const SignalStrengthBadge({super.key, required this.signalDbm});

  final int signalDbm;

  @override
  Widget build(BuildContext context) {
    final color = signalDbm >= -60
        ? const Color(0xFF2E9B70)
        : signalDbm >= -75
            ? const Color(0xFFE59A45)
            : Theme.of(context).colorScheme.error;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        '$signalDbm dBm',
        style: TextStyle(color: color, fontWeight: FontWeight.w800),
      ),
    );
  }
}
