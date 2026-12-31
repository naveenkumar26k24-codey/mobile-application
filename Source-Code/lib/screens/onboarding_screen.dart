import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _steps = [
    _OnboardingStep(
      icon: Icons.location_on_outlined,
      eyebrow: 'STEP 01 · LOCATION',
      title: 'Choose the intersection',
      description: 'Pin the crossing where the traffic signal is damaged, dark, or behaving unexpectedly.',
    ),
    _OnboardingStep(
      icon: Icons.camera_alt_outlined,
      eyebrow: 'STEP 02 · DETAILS',
      title: 'Describe what you see',
      description: 'Add a short note and, when safe, a photo so responders can understand the issue.',
    ),
    _OnboardingStep(
      icon: Icons.update_outlined,
      eyebrow: 'STEP 03 · FOLLOW-UP',
      title: 'Keep track of your report',
      description: 'Review the report status and stay informed as the signal issue is addressed.',
    ),
  ];

  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeInOutCubic,
    );
  }

  void _continue() {
    if (_currentPage == _steps.length - 1) {
      Navigator.of(context)
          .pushNamedAndRemoveUntil(AppRoutes.roles, (route) => false);
      return;
    }
    _goToPage(_currentPage + 1);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xLarge,
                AppSpacing.medium,
                AppSpacing.xLarge,
                AppSpacing.small,
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Back',
                    onPressed: () {
                      if (_currentPage == 0) {
                        Navigator.of(context).maybePop();
                      } else {
                        _goToPage(_currentPage - 1);
                      }
                    },
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const SizedBox(width: AppSpacing.small),
                  Expanded(
                    child: Text(
                      'How reporting works',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                        AppRoutes.roles,
                        (route) => false,
                      );
                    },
                    child: const Text('Skip'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _steps.length,
                onPageChanged: (page) => setState(() => _currentPage = page),
                itemBuilder: (context, index) {
                  final step = _steps[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xLarge,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _StepIllustration(icon: step.icon),
                        const SizedBox(height: AppSpacing.xxLarge),
                        Text(
                          step.eyebrow,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: colors.secondary,
                                letterSpacing: 1.1,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        Text(
                          step.title,
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.small),
                        Text(
                          step.description,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: colors.onSurfaceVariant,
                                height: 1.5,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.xLarge,
                AppSpacing.medium,
                AppSpacing.xLarge,
                AppSpacing.xLarge,
              ),
              child: Row(
                children: [
                  Text(
                    '${_currentPage + 1} of ${_steps.length}',
                    style: Theme.of(context).textTheme.labelLarge
                        ?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(width: AppSpacing.medium),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: (_currentPage + 1) / _steps.length,
                        minHeight: 5,
                        backgroundColor: colors.surfaceContainerHighest,
                        valueColor: AlwaysStoppedAnimation(colors.secondary),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.medium),
                  FilledButton(
                    onPressed: _continue,
                    child: Text(
                      _currentPage == _steps.length - 1
                          ? 'Get started'
                          : 'Next',
                    ),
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

class _StepIllustration extends StatelessWidget {
  const _StepIllustration({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: 184,
      height: 184,
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.56),
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 116,
            height: 116,
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(
                  color: colors.primary.withValues(alpha: 0.12),
                  blurRadius: 28,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
          ),
          Icon(icon, size: 56, color: colors.primary),
          Positioned(
            right: 28,
            bottom: 28,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppTheme.successColor(context),
                shape: BoxShape.circle,
                border: Border.all(color: colors.surface, width: 3),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 18,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingStep {
  const _OnboardingStep({
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String eyebrow;
  final String title;
  final String description;
}
