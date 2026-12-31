import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../widgets/traffic_signal_illustration.dart';

class CameraCaptureScreen extends StatefulWidget {
  const CameraCaptureScreen({super.key});

  @override
  State<CameraCaptureScreen> createState() => _CameraCaptureScreenState();
}

class _CameraCaptureScreenState extends State<CameraCaptureScreen> {
  static const _demoPhotoName = 'traffic-signal-demo-capture.jpg';

  bool _hasCaptured = false;

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF0B1722);
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        foregroundColor: Colors.white,
        title: Text(
          'Capture signal photo',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
              ),
        ),
        leading: IconButton(
          tooltip: 'Close camera',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.pageInsets,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.camera_alt_outlined, color: Colors.white70),
                  const SizedBox(width: AppSpacing.small),
                  Text(
                    _hasCaptured ? 'CAPTURED PREVIEW' : 'DEMO CAMERA',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.medium),
              Text(
                _hasCaptured
                    ? 'Review your signal photo'
                    : 'Frame the faulty traffic signal',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
              ),
              const SizedBox(height: AppSpacing.large),
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 1.05,
                    child: Stack(
                      children: [
                        const Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.all(Radius.circular(24)),
                            child: TrafficSignalIllustration(),
                          ),
                        ),
                        Positioned(
                          top: AppSpacing.medium,
                          right: AppSpacing.medium,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: background.withValues(alpha: 0.84),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.medium,
                                vertical: AppSpacing.small,
                              ),
                              child: Text(
                                _hasCaptured ? 'Preview ready' : 'Camera preview',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (_hasCaptured)
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(24)),
                                border: Border.all(
                                  color: colors.secondary,
                                  width: 3,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.large),
              Text(
                'Camera interaction is simulated. No camera is accessed and no image is uploaded.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xLarge),
              if (_hasCaptured)
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: AppSpacing.medium,
                  runSpacing: AppSpacing.small,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => setState(() => _hasCaptured = false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                      ),
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Retake'),
                    ),
                    FilledButton.icon(
                      onPressed: () => Navigator.of(context).pop(_demoPhotoName),
                      icon: const Icon(Icons.check_rounded),
                      label: const Text('Confirm photo'),
                    ),
                  ],
                )
              else
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Semantics(
                        button: true,
                        label: 'Capture demo photo',
                        child: IconButton(
                          key: const ValueKey('capture-photo'),
                          onPressed: () =>
                              setState(() => _hasCaptured = true),
                          iconSize: 64,
                          style: IconButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: colors.primary,
                            minimumSize: const Size(84, 84),
                          ),
                          icon: const Icon(Icons.camera_alt_rounded),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.small),
                      const Text(
                        'Capture photo',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: AppSpacing.small),
            ],
          ),
        ),
      ),
    );
  }
}
