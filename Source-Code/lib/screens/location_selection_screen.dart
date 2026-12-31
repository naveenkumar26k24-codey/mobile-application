import 'package:flutter/material.dart';

import '../models/report_location_selection.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

class LocationSelectionScreen extends StatefulWidget {
  const LocationSelectionScreen({super.key});

  @override
  State<LocationSelectionScreen> createState() =>
      _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends State<LocationSelectionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _junctionController = TextEditingController(
    text: ReportLocationSelection.sample.junctionName,
  );
  ReportLocationSelection _selection = ReportLocationSelection.sample;
  bool _usingSampleCurrentLocation = false;

  @override
  void dispose() {
    _junctionController.dispose();
    super.dispose();
  }

  void _useCurrentLocation() {
    setState(() {
      _selection = ReportLocationSelection.sample;
      _junctionController.text = _selection.junctionName;
      _usingSampleCurrentLocation = true;
    });
  }

  void _confirmLocation() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pop(
      ReportLocationSelection(
        junctionName: _junctionController.text.trim(),
        address: _selection.address,
        latitude: _selection.latitude,
        longitude: _selection.longitude,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: const Text('Select location'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: AppSpacing.pageInsets,
                children: [
                  Text(
                    'Pinpoint the intersection',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'Review the sample map, edit the junction name, or use the demo current location.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.large),
                  const _MapPlaceholder(),
                  const SizedBox(height: AppSpacing.medium),
                  Row(
                    children: [
                      Expanded(
                        child: _CoordinateCard(
                          label: 'LATITUDE',
                          value: _selection.latitude.toStringAsFixed(4),
                          icon: Icons.north_rounded,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.medium),
                      Expanded(
                        child: _CoordinateCard(
                          label: 'LONGITUDE',
                          value: _selection.longitude.toStringAsFixed(4),
                          icon: Icons.east_rounded,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.large),
                  TextFormField(
                    key: const ValueKey('selected-junction-name'),
                    controller: _junctionController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Junction name',
                      prefixIcon: Icon(Icons.alt_route_rounded),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Enter a junction name.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.small),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.location_on_outlined,
                      color: colors.primary,
                    ),
                    title: const Text('Sample address'),
                    subtitle: Text(_selection.address),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  OutlinedButton.icon(
                    key: const ValueKey('use-current-location'),
                    onPressed: _useCurrentLocation,
                    icon: const Icon(Icons.my_location_rounded),
                    label: const Text('Use current location'),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    _usingSampleCurrentLocation
                        ? 'Sample current location selected. GPS is not accessed.'
                        : 'Sample coordinates only. This screen does not access GPS or online maps.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.large),
                  FilledButton.icon(
                    onPressed: _confirmLocation,
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Use this location'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      label: 'Sample map preview of Market Street and 5th Street',
      child: Container(
        height: 260,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppTheme.radius),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _MapPlaceholderPainter(
                  isDark: Theme.of(context).brightness == Brightness.dark,
                ),
              ),
            ),
            Positioned(
              top: AppSpacing.medium,
              left: AppSpacing.medium,
              right: AppSpacing.medium,
              child: const Align(
                alignment: Alignment.topLeft,
                child: _MapTag(
                  icon: Icons.map_outlined,
                  label: 'SAMPLE MAP',
                ),
              ),
            ),
            const Align(
              child: Icon(
                Icons.location_on_rounded,
                size: 48,
                color: AppTheme.danger,
                shadows: [
                  Shadow(
                    color: Color(0x44000000),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: AppSpacing.medium,
              left: AppSpacing.medium,
              right: AppSpacing.medium,
              child: _MapTag(
                icon: Icons.alt_route_rounded,
                label: 'Market Street & 5th Street',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoordinateCard extends StatelessWidget {
  const _CoordinateCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 18, color: colors.primary),
                      const SizedBox(width: AppSpacing.xSmall),
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                    letterSpacing: 0.4,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapTag extends StatelessWidget {
  const _MapTag({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium,
        vertical: AppSpacing.small,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: AppSpacing.small),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPlaceholderPainter extends CustomPainter {
  const _MapPlaceholderPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final base = isDark ? const Color(0xFF253746) : const Color(0xFFE4ECE7);
    final park = isDark ? const Color(0xFF30493F) : const Color(0xFFC9DDCC);
    final road = isDark ? const Color(0xFF526371) : const Color(0xFFFAFCFA);
    final lane = isDark ? const Color(0xFF82909A) : const Color(0xFFCCD5D0);

    canvas.drawRect(Offset.zero & size, Paint()..color = base);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.06, size.height * 0.12, size.width * 0.22, size.height * 0.21),
        const Radius.circular(14),
      ),
      Paint()..color = park,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.72, size.height * 0.62, size.width * 0.2, size.height * 0.24),
        const Radius.circular(14),
      ),
      Paint()..color = park,
    );

    final roadPaint = Paint()
      ..color = road
      ..strokeWidth = 28
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(
        Offset(size.width * 0.08, size.height * 0.73),
        Offset(size.width * 0.9, size.height * 0.27),
        roadPaint,
      )
      ..drawLine(
        Offset(size.width * 0.49, size.height * 0.08),
        Offset(size.width * 0.53, size.height * 0.92),
        roadPaint,
      )
      ..drawLine(
        Offset(size.width * 0.08, size.height * 0.42),
        Offset(size.width * 0.91, size.height * 0.52),
        roadPaint,
      );

    final centerLinePaint = Paint()
      ..color = lane
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width * 0.08, size.height * 0.73),
      Offset(size.width * 0.9, size.height * 0.27),
      centerLinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _MapPlaceholderPainter oldDelegate) {
    return oldDelegate.isDark != isDark;
  }
}
