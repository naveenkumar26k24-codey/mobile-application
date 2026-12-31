import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/signal_sync_logo.dart';

class SignalSyncSplashScreen extends StatefulWidget {
  const SignalSyncSplashScreen({super.key});

  @override
  State<SignalSyncSplashScreen> createState() => _SignalSyncSplashScreenState();
}

class _SignalSyncSplashScreenState extends State<SignalSyncSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _scale = Tween<double>(begin: 0.86, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.addStatusListener(_handleAnimationStatus);
    _controller.forward();
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      Navigator.of(context).pushReplacementNamed(AppRoutes.welcome);
    }
  }

  @override
  void dispose() {
    _controller
      ..removeStatusListener(_handleAnimationStatus)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primary, Color(0xFF0D3447)],
          ),
        ),
        child: SafeArea(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Stack(
                children: [
                  Center(
                    child: Opacity(
                      opacity: _fade.value,
                      child: Transform.scale(
                        scale: _scale.value,
                        child: child,
                      ),
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.xxLarge,
                    right: AppSpacing.xxLarge,
                    bottom: AppSpacing.xxLarge,
                    child: Column(
                      children: [
                        Text(
                          'PREPARING YOUR SAFETY NETWORK',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: Colors.white.withValues(alpha: 0.72),
                                letterSpacing: 1.2,
                                fontWeight: FontWeight.w700,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            value: _controller.value,
                            minHeight: 4,
                            backgroundColor: Colors.white.withValues(alpha: 0.16),
                            valueColor: const AlwaysStoppedAnimation(Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SignalSyncLogo(
                  size: 96,
                  backgroundColor: Color(0x26FFFFFF),
                  foregroundColor: Colors.white,
                  signalColor: Color(0xFF82D4C0),
                ),
                SizedBox(height: AppSpacing.xxLarge),
                Text(
                  'SignalSync',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    height: 1.1,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: AppSpacing.small),
                Text(
                  'Clarity when every signal matters.',
                  style: TextStyle(
                    color: Color(0xFFD8E8F2),
                    fontSize: 16,
                    height: 1.4,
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
