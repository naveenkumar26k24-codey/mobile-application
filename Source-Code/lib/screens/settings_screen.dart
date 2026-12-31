import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';
import '../widgets/app_page_header.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: AppSpacing.pageInsets,
        children: [
          const AppPageHeader(title: 'Settings'),
          const SizedBox(height: AppSpacing.large),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                const ListTile(
                  leading: CircleAvatar(child: Icon(Icons.person_outline)),
                  title: Text('Alex Morgan', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text('Local profile'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Appearance'),
                  subtitle: Text(_themeLabel(themeMode)),
                  trailing: DropdownButton<ThemeMode>(
                    value: themeMode,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(value: ThemeMode.system, child: Text('Auto')),
                      DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                      DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                    ],
                    onChanged: (value) {
                      if (value != null) onThemeModeChanged(value);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          const Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  value: true,
                  onChanged: null,
                  secondary: Icon(Icons.notifications_outlined),
                  title: Text('Device alerts'),
                  subtitle: Text('Connection and battery updates'),
                ),
                Divider(height: 1),
                SwitchListTile(
                  value: false,
                  onChanged: null,
                  secondary: Icon(Icons.location_on_outlined),
                  title: Text('Location sharing'),
                  subtitle: Text('Share tracker position'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          const Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('SignalSync'),
              subtitle: Text('Version 1.0.0'),
              trailing: Icon(Icons.chevron_right),
            ),
          ),
        ],
      ),
    );
  }

  String _themeLabel(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.system => 'System default',
      ThemeMode.light => 'Light theme',
      ThemeMode.dark => 'Dark theme',
    };
  }
}
