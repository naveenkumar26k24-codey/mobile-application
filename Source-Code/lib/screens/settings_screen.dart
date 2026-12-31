import 'package:flutter/material.dart';

import '../models/user_role.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_page_header.dart';
import 'profile_settings_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _deviceAlertsEnabled = true;
  bool _locationSharingEnabled = false;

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
                ListTile(
                  key: const ValueKey('generic-profile-settings'),
                  leading: const CircleAvatar(
                    child: Icon(Icons.person_outline),
                  ),
                  title: const Text(
                    'Alex Morgan',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Local demo profile'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ProfileSettingsScreen(
                          role: UserRole.citizen,
                        ),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Appearance'),
                  subtitle: Text(_themeLabel(widget.themeMode)),
                  trailing: DropdownButton<ThemeMode>(
                    key: const ValueKey('theme-mode-dropdown'),
                    value: widget.themeMode,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('Auto'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Light'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Dark'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) widget.onThemeModeChanged(value);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  key: const ValueKey('device-alerts-toggle'),
                  value: _deviceAlertsEnabled,
                  onChanged: (value) =>
                      setState(() => _deviceAlertsEnabled = value),
                  secondary: const Icon(Icons.notifications_outlined),
                  title: const Text('Device alerts'),
                  subtitle: const Text('Connection and battery updates'),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  key: const ValueKey('location-sharing-toggle'),
                  value: _locationSharingEnabled,
                  onChanged: (value) =>
                      setState(() => _locationSharingEnabled = value),
                  secondary: const Icon(Icons.location_on_outlined),
                  title: const Text('Location sharing'),
                  subtitle: const Text('Demo preference only; no location is sent'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  key: const ValueKey('generic-about'),
                  leading: const Icon(Icons.info_outline),
                  title: const Text('SignalSync'),
                  subtitle: const Text('Version 1.0.0 • Frontend demo'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('About SignalSync'),
                      content: const Text(
                        'SignalSync is a frontend demonstration powered by sample data. No backend or database is connected.',
                      ),
                      actions: [
                        FilledButton(
                          onPressed: () =>
                              Navigator.of(dialogContext).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Privacy'),
                  subtitle: const Text('Local demo preferences only'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (dialogContext) => AlertDialog(
                      title: const Text('Privacy'),
                      content: const Text(
                        'Profile and preference changes are only shown in this demo UI. No location or account information is sent to a service.',
                      ),
                      actions: [
                        FilledButton(
                          onPressed: () =>
                              Navigator.of(dialogContext).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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
