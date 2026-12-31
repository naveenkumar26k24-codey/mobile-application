import 'package:flutter/material.dart';

import 'models/user_role.dart';
import 'routes/app_routes.dart';
import 'screens/app_shell.dart';
import 'screens/citizen_dashboard_screen.dart';
import 'screens/login_screen.dart';
import 'screens/maintenance_dashboard_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/registration_screen.dart';
import 'screens/role_selection_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/traffic_authority_dashboard_screen.dart';
import 'screens/traffic_authority_reports_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class SignalSyncApp extends StatelessWidget {
  const SignalSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SignalSync',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SignalSyncSplashScreen(),
        AppRoutes.welcome: (_) => const WelcomeScreen(),
        AppRoutes.onboarding: (_) => const OnboardingScreen(),
        AppRoutes.roles: (_) => const RoleSelectionScreen(),
        AppRoutes.citizenLogin: (_) => const LoginScreen(role: UserRole.citizen),
        AppRoutes.citizenRegistration: (_) => const RegistrationScreen(),
        AppRoutes.citizenDashboard: (_) => const CitizenDashboardScreen(),
        AppRoutes.authorityLogin: (_) => const LoginScreen(role: UserRole.trafficAuthority),
        AppRoutes.authorityDashboard: (_) =>
            const TrafficAuthorityDashboardScreen(),
        AppRoutes.authorityReports: (_) =>
            const TrafficAuthorityReportsScreen(),
        AppRoutes.maintenanceLogin: (_) => const LoginScreen(role: UserRole.maintenanceTeam),
        AppRoutes.maintenanceDashboard: (_) =>
            const MaintenanceDashboardScreen(),
        AppRoutes.home: (_) => const SignalSyncShell(),
      },
    );
  }
}
