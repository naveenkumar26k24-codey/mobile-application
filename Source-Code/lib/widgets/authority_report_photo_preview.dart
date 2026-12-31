import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AuthorityReportPhotoPreview extends StatelessWidget {
  const AuthorityReportPhotoPreview({
    super.key,
    required this.reportId,
    required this.junctionName,
    required this.photoName,
    this.width,
    this.height = 96,
  });

  final String reportId;
  final String junctionName;
  final String? photoName;
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      key: ValueKey('authority-report-photo-$reportId'),
      image: true,
      label: photoName == null
          ? 'No photo attached for $junctionName'
          : 'Demo photo preview for $junctionName',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
        child: SizedBox(
          width: width,
          height: height,
          child: photoName == null
              ? ColoredBox(
                  color: colors.surfaceContainerHighest,
                  child: Icon(
                    Icons.add_a_photo_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                )
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: _AuthorityReportImagePainter(colors: colors),
                    ),
                    Positioned(
                      left: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.62),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.photo_camera_outlined,
                              size: 12,
                              color: Colors.white,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'DEMO PHOTO',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _AuthorityReportImagePainter extends CustomPainter {
  const _AuthorityReportImagePainter({required this.colors});

  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    final sky = Paint()..color = colors.primaryContainer;
    final building = Paint()..color = colors.surface.withValues(alpha: 0.84);
    final road = Paint()..color = const Color(0xFF344A5C);
    final lane = Paint()
      ..color = Colors.white.withValues(alpha: 0.8)
      ..strokeWidth = size.width * 0.018
      ..strokeCap = StrokeCap.round;

    canvas
      ..drawRect(Offset.zero & size, sky)
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width * 0.08,
            size.height * 0.18,
            size.width * 0.2,
            size.height * 0.4,
          ),
          Radius.circular(size.width * 0.025),
        ),
        building,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width * 0.34,
            size.height * 0.28,
            size.width * 0.15,
            size.height * 0.3,
          ),
          Radius.circular(size.width * 0.02),
        ),
        building,
      )
      ..drawRect(
        Rect.fromLTWH(
          0,
          size.height * 0.64,
          size.width,
          size.height * 0.36,
        ),
        road,
      );

    for (var index = 0; index < 4; index++) {
      final x = size.width * (0.12 + index * 0.22);
      canvas.drawLine(
        Offset(x, size.height * 0.82),
        Offset(x + size.width * 0.1, size.height * 0.82),
        lane,
      );
    }

    final pole = Paint()
      ..color = const Color(0xFF20394C)
      ..strokeWidth = size.width * 0.035
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(
        Offset(size.width * 0.76, size.height * 0.72),
        Offset(size.width * 0.76, size.height * 0.2),
        pole,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            size.width * 0.66,
            size.height * 0.14,
            size.width * 0.2,
            size.height * 0.35,
          ),
          Radius.circular(size.width * 0.04),
        ),
        pole,
      );

    final lights = [colors.error, colors.tertiary, colors.secondary];
    for (var index = 0; index < lights.length; index++) {
      canvas.drawCircle(
        Offset(size.width * 0.76, size.height * (0.2 + index * 0.105)),
        size.width * 0.035,
        Paint()..color = lights[index],
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AuthorityReportImagePainter oldDelegate) {
    return oldDelegate.colors != colors;
  }
}
