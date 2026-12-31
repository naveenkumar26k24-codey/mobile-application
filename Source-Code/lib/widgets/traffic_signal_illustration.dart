import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class TrafficSignalIllustration extends StatelessWidget {
  const TrafficSignalIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: 'Illustration of a traffic signal and a marked report location',
      child: Container(
        height: 236,
        decoration: BoxDecoration(
          color: colors.primaryContainer.withValues(alpha: 0.42),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: colors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _TrafficScenePainter(colors),
              ),
            ),
            Positioned(
              top: 16,
              left: 16,
              child: _SceneTag(
                icon: Icons.warning_amber_rounded,
                label: 'SIGNAL ISSUE',
                color: colors.error,
              ),
            ),
            Positioned(
              right: 16,
              bottom: 16,
              child: _SceneTag(
                icon: Icons.location_on_outlined,
                label: 'Intersection marked',
                color: colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SceneTag extends StatelessWidget {
  const _SceneTag({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrafficScenePainter extends CustomPainter {
  const _TrafficScenePainter(this.colors);

  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    const sceneSize = Size(360, 236);
    final scale = math.min(
      size.width / sceneSize.width,
      size.height / sceneSize.height,
    ).toDouble();
    canvas
      ..save()
      ..translate(
        (size.width - sceneSize.width * scale) / 2,
        (size.height - sceneSize.height * scale) / 2,
      )
      ..scale(scale);

    final glowPaint = Paint()..color = colors.primary.withValues(alpha: 0.08);
    canvas.drawCircle(const Offset(179, 110), 104, glowPaint);

    final roadPaint = Paint()..color = const Color(0xFF344A5C);
    final road = Path()
      ..moveTo(20, 170)
      ..lineTo(88, 110)
      ..lineTo(280, 110)
      ..lineTo(344, 170)
      ..lineTo(344, 206)
      ..lineTo(20, 206)
      ..close();
    canvas.drawPath(road, roadPaint);

    final lanePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.72)
      ..strokeWidth = 3;
    for (var i = 0; i < 6; i++) {
      final x = 56.0 + i * 48;
      canvas.drawLine(Offset(x, 183), Offset(x + 18, 183), lanePaint);
    }

    final crossingPaint = Paint()..color = Colors.white.withValues(alpha: 0.82);
    for (var i = 0; i < 5; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(94.0 + i * 14, 147, 8, 29),
          const Radius.circular(2),
        ),
        crossingPaint,
      );
    }

    final polePaint = Paint()
      ..color = const Color(0xFF20394C)
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(244, 154), const Offset(244, 60), polePaint);

    final housing = RRect.fromRectAndRadius(
      const Rect.fromLTWH(220, 42, 48, 116),
      const Radius.circular(15),
    );
    canvas.drawRRect(housing, Paint()..color = const Color(0xFF20394C));

    final lightColors = [
      colors.error,
      colors.tertiary.withValues(alpha: 0.46),
      colors.secondary.withValues(alpha: 0.34),
    ];
    for (var i = 0; i < lightColors.length; i++) {
      final center = Offset(244, 64.0 + i * 36);
      canvas.drawCircle(center, 10, Paint()..color = lightColors[i]);
      if (i == 0) {
        canvas.drawCircle(
          center,
          14,
          Paint()
            ..color = colors.error.withValues(alpha: 0.2)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }

    final marker = Path()
      ..moveTo(108, 116)
      ..cubicTo(108, 104, 117, 96, 128, 96)
      ..cubicTo(139, 96, 148, 104, 148, 116)
      ..cubicTo(148, 129, 128, 148, 128, 148)
      ..cubicTo(128, 148, 108, 129, 108, 116)
      ..close();
    canvas.drawShadow(marker, Colors.black.withValues(alpha: 0.2), 4, true);
    canvas.drawPath(marker, Paint()..color = colors.secondary);
    canvas.drawCircle(const Offset(128, 115), 6, Paint()..color = Colors.white);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TrafficScenePainter oldDelegate) {
    return oldDelegate.colors != colors;
  }
}
