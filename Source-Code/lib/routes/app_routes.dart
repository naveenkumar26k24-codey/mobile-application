import 'package:flutter/material.dart';

import '../models/user_role.dart';

class AppRoute {
  const AppRoute({
    required this.path,
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String path;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

abstract final class AppRoutes {
  static const splash = '/';
  static const welcome = '/welcome';
  static const onboarding = '/onboarding';
  static const roles = '/roles';
  static const citizenLogin = '/login/citizen';
  static const citizenRegistration = '/register/citizen';
  static const citizenDashboard = '/citizen';
  static const authorityLogin = '/login/authority';
  static const authorityDashboard = '/traffic-authority';
  static const authorityReports = '/traffic-authority/reports';
  static const maintenanceLogin = '/login/maintenance';
  static const maintenanceDashboard = '/maintenance';
  static const home = '/app';
  static const overview = '/overview';
  static const devices = '/devices';
  static const analytics = '/analytics';
  static const settings = '/settings';

  static const tabs = <AppRoute>[
    AppRoute(
      path: overview,
      label: 'Overview',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
    ),
    AppRoute(
      path: devices,
      label: 'Devices',
      icon: Icons.sensors_outlined,
      selectedIcon: Icons.sensors,
    ),
    AppRoute(
      path: analytics,
      label: 'Analytics',
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics,
    ),
    AppRoute(
      path: settings,
      label: 'Settings',
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
    ),
  ];

  static int indexFor(String? path) {
    final index = tabs.indexWhere((tab) => tab.path == path);
    return index < 0 ? 0 : index;
  }

  static String loginRouteFor(UserRole role) {
    return switch (role) {
      UserRole.citizen => citizenLogin,
      UserRole.trafficAuthority => authorityLogin,
      UserRole.maintenanceTeam => maintenanceLogin,
    };
  }
}
