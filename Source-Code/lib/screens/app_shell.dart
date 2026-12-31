import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import 'analytics_screen.dart';
import 'dashboard_screen.dart';
import 'devices_screen.dart';
import 'settings_screen.dart';

class SignalSyncShell extends StatefulWidget {
  const SignalSyncShell({super.key});

  @override
  State<SignalSyncShell> createState() => _SignalSyncShellState();
}

class _SignalSyncShellState extends State<SignalSyncShell> {
  ThemeMode _themeMode = ThemeMode.system;
  String _selectedRoute = AppRoutes.overview;

  int get _selectedIndex => AppRoutes.indexFor(_selectedRoute);

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      const DashboardScreen(),
      const DevicesScreen(),
      const AnalyticsScreen(),
      SettingsScreen(
        themeMode: _themeMode,
        onThemeModeChanged: (mode) => setState(() => _themeMode = mode),
      ),
    ];

    return Theme(
      data: switch (_themeMode) {
        ThemeMode.system => Theme.of(context),
        ThemeMode.light => AppTheme.light,
        ThemeMode.dark => AppTheme.dark,
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final useRail = constraints.maxWidth >= 700;
          if (!useRail) {
            return Scaffold(
              body: IndexedStack(index: _selectedIndex, children: destinations),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) {
                  setState(() => _selectedRoute = AppRoutes.tabs[index].path);
                },
                destinations: AppRoutes.tabs
                    .map(
                      (route) => NavigationDestination(
                        icon: Icon(route.icon),
                        selectedIcon: Icon(route.selectedIcon),
                        label: route.label,
                      ),
                    )
                    .toList(),
              ),
            );
          }

          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  labelType: NavigationRailLabelType.all,
                  onDestinationSelected: (index) {
                    setState(() => _selectedRoute = AppRoutes.tabs[index].path);
                  },
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.large,
                    ),
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Icon(
                        Icons.health_and_safety_outlined,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  destinations: AppRoutes.tabs
                      .map(
                        (route) => NavigationRailDestination(
                          icon: Icon(route.icon),
                          selectedIcon: Icon(route.selectedIcon),
                          label: Text(route.label),
                        ),
                      )
                      .toList(),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: IndexedStack(index: _selectedIndex, children: destinations),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
