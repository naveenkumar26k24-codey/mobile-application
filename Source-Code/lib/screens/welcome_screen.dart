import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../widgets/signal_sync_logo.dart';
import '../widgets/traffic_signal_illustration.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: AppSpacing.pageInsets,
              children: [
                Row(
                  children: [
                    const SignalSyncLogo(size: 44),
                    const SizedBox(width: AppSpacing.medium),
                    Expanded(
                      child: Text(
                        'SignalSync',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.small),
                    Flexible(
                      child: Text(
                        'CITIZEN REPORTING',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: colors.secondary,
                              letterSpacing: 0.8,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xLarge),
                const TrafficSignalIllustration(),
                const SizedBox(height: AppSpacing.xLarge),
                Text(
                  'Safer streets start with a signal.',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  'Report broken traffic lights in your community. Share the intersection and what you see so the right people can respond.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.5,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xLarge),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.onboarding);
                  },
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Get started'),
                ),
                const SizedBox(height: AppSpacing.small),
                OutlinedButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(AppRoutes.roles);
                  },
                  child: const Text('Log in'),
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  'If there is immediate danger, contact local emergency services.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
