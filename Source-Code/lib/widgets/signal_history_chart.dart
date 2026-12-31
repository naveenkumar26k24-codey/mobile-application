import 'package:flutter/material.dart';

class SignalHistoryChart extends StatelessWidget {
  const SignalHistoryChart({super.key, required this.values});

  final List<double> values;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: CustomPaint(
        painter: _SignalHistoryPainter(
          colors: Theme.of(context).colorScheme,
          values: values,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _SignalHistoryPainter extends CustomPainter {
  const _SignalHistoryPainter({required this.colors, required this.values});

  final ColorScheme colors;
  final List<double> values;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = colors.outlineVariant.withValues(alpha: 0.5)
      ..strokeWidth = 1;
    for (var i = 0; i < 5; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (values.isEmpty) return;

    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = values.length == 1 ? size.width / 2 : size.width * i / (values.length - 1);
      final y = size.height * values[i].clamp(0.0, 1.0).toDouble();
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final area = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(area, Paint()..color = colors.primary.withValues(alpha: 0.12));
    canvas.drawPath(
      path,
      Paint()
        ..color = colors.primary
        ..strokeWidth = 3
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _SignalHistoryPainter oldDelegate) {
    return oldDelegate.colors != colors || oldDelegate.values != values;
  }
}
