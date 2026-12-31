import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/signal_sync_logo.dart';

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
                const SizedBox(height: AppSpacing.xxLarge),
                const Center(child: SignalSyncLogo(size: 76)),
                const SizedBox(height: AppSpacing.xLarge),
                Text(
                  'Welcome to SignalSync',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  'A clearer view of your safety network.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxLarge),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.large),
                    child: Column(
                      children: const [
                        _WelcomeFeature(
                          icon: Icons.sensors_outlined,
                          title: 'See what is connected',
                          subtitle: 'Keep an at-a-glance view of your devices.',
                        ),
                        Divider(height: AppSpacing.xxLarge),
                        _WelcomeFeature(
                          icon: Icons.network_check,
                          title: 'Understand signal health',
                          subtitle: 'Spot weak or offline signals quickly.',
                        ),
                        Divider(height: AppSpacing.xxLarge),
                        _WelcomeFeature(
                          icon: Icons.analytics_outlined,
                          title: 'Stay informed',
                          subtitle: 'Review network activity and key metrics.',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xLarge),
                FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushReplacementNamed(AppRoutes.home);
                  },
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Enter SignalSync'),
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  'SignalSync is showing sample data for this preview.',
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

class _WelcomeFeature extends StatelessWidget {
  const _WelcomeFeature({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: colors.secondaryContainer,
        foregroundColor: colors.onSecondaryContainer,
        child: Icon(icon),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
    );
  }
}
