import 'package:flutter/material.dart';

import '../models/user_role.dart';
import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({
    super.key,
    required this.role,
  });

  final UserRole role;

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  late _ProfileDetails _profile = _profileFor(widget.role);

  Future<void> _editProfile() async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: _profile.name);
    final emailController = TextEditingController(text: _profile.email);
    final phoneController = TextEditingController(text: _profile.phone);

    final updatedProfile = await showDialog<_ProfileDetails>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit profile'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  key: const ValueKey('profile-edit-name'),
                  controller: nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Full name'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter your name.'
                      : null,
                ),
                const SizedBox(height: AppSpacing.medium),
                TextFormField(
                  key: const ValueKey('profile-edit-email'),
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    return email.contains('@') && email.contains('.')
                        ? null
                        : 'Enter a valid email address.';
                  },
                ),
                const SizedBox(height: AppSpacing.medium),
                TextFormField(
                  key: const ValueKey('profile-edit-phone'),
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Phone'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter your phone number.'
                      : null,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const ValueKey('profile-edit-save'),
            onPressed: () {
              if (!(formKey.currentState?.validate() ?? false)) return;
              Navigator.of(dialogContext).pop(
                _ProfileDetails(
                  name: nameController.text.trim(),
                  email: emailController.text.trim(),
                  phone: phoneController.text.trim(),
                  organization: _profile.organization,
                ),
              );
            },
            child: const Text('Save profile'),
          ),
        ],
      ),
    );

    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    if (!mounted || updatedProfile == null) return;

    setState(() => _profile = updatedProfile);
    _showDemoMessage('Profile updated on this screen only.');
  }

  Future<void> _changePassword() async {
    final formKey = GlobalKey<FormState>();
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    var obscurePasswords = true;

    final changed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Change password'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    key: const ValueKey('password-current'),
                    controller: currentPasswordController,
                    obscureText: obscurePasswords,
                    decoration: InputDecoration(
                      labelText: 'Current password',
                      suffixIcon: IconButton(
                        tooltip:
                            obscurePasswords ? 'Show passwords' : 'Hide passwords',
                        onPressed: () => setDialogState(
                          () => obscurePasswords = !obscurePasswords,
                        ),
                        icon: Icon(
                          obscurePasswords
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter your current password.'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  TextFormField(
                    key: const ValueKey('password-new'),
                    controller: newPasswordController,
                    obscureText: obscurePasswords,
                    decoration: const InputDecoration(
                      labelText: 'New password',
                    ),
                    validator: (value) {
                      if (value == null || value.length < 8) {
                        return 'Use at least 8 characters.';
                      }
                      if (value == currentPasswordController.text) {
                        return 'Choose a different password.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  TextFormField(
                    key: const ValueKey('password-confirm'),
                    controller: confirmPasswordController,
                    obscureText: obscurePasswords,
                    decoration: const InputDecoration(
                      labelText: 'Confirm new password',
                    ),
                    validator: (value) =>
                        value != newPasswordController.text
                            ? 'Passwords do not match.'
                            : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              key: const ValueKey('password-change-submit'),
              onPressed: () {
                if (!(formKey.currentState?.validate() ?? false)) return;
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Update password'),
            ),
          ],
        ),
      ),
    );

    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    if (!mounted || changed != true) return;
    _showDemoMessage(
      'Password change confirmed for this demo. No account service was contacted.',
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.logout_rounded),
        title: const Text('Log out?'),
        content: const Text(
          'Return to role selection? This demo does not create or end a real account session.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const ValueKey('profile-logout-confirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.roles,
      (_) => false,
    );
  }

  void _showInfo(String title, IconData icon, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(icon),
        title: Text(title),
        content: Text(message),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showDemoMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & settings')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: ListView(
              padding: AppSpacing.pageInsets,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xLarge),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: colors.primaryContainer,
                              foregroundColor: colors.onPrimaryContainer,
                              child: Icon(widget.role.icon, size: 32),
                            ),
                            const SizedBox(width: AppSpacing.large),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _profile.name,
                                    style:
                                        Theme.of(context).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: AppSpacing.xSmall),
                                  Text(
                                    _profile.email,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.verified_user_outlined,
                              color: colors.primary,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.large),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            key: const ValueKey('profile-edit-button'),
                            onPressed: _editProfile,
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit profile'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  'Profile details',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.medium),
                Card(
                  child: Column(
                    children: [
                      _ProfileDetailTile(
                        icon: Icons.badge_outlined,
                        title: 'Role',
                        value: widget.role.label,
                      ),
                      const Divider(height: 1),
                      _ProfileDetailTile(
                        icon: Icons.alternate_email_rounded,
                        title: 'Email address',
                        value: _profile.email,
                      ),
                      const Divider(height: 1),
                      _ProfileDetailTile(
                        icon: Icons.phone_outlined,
                        title: 'Phone number',
                        value: _profile.phone,
                      ),
                      const Divider(height: 1),
                      _ProfileDetailTile(
                        icon: Icons.apartment_outlined,
                        title: 'Team / area',
                        value: _profile.organization,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                Text(
                  'Account settings',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.medium),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        key: const ValueKey('profile-change-password'),
                        leading: const Icon(Icons.lock_outline_rounded),
                        title: const Text('Change password'),
                        subtitle: const Text('Update your demo sign-in password'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: _changePassword,
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.help_outline_rounded),
                        title: const Text('Help & support'),
                        subtitle: const Text('Find help for using SignalSync'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _showInfo(
                          'Help & support',
                          Icons.help_outline_rounded,
                          'For this frontend demo, explore the report, tracking, review, and repair screens. No support request is sent.',
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.info_outline_rounded),
                        title: const Text('About SignalSync'),
                        subtitle: const Text('Version 1.0 • Frontend demo'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _showInfo(
                          'About SignalSync',
                          Icons.info_outline_rounded,
                          'SignalSync demonstrates traffic-signal reporting and repair coordination with sample data. It has no connected backend or database.',
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.privacy_tip_outlined),
                        title: const Text('Privacy policy'),
                        subtitle: const Text('How this demo handles your information'),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => _showInfo(
                          'Privacy policy',
                          Icons.privacy_tip_outlined,
                          'This app uses sample profile and report data for display. Profile edits and password changes stay in this demo UI; no personal information is uploaded or stored by a service.',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                OutlinedButton.icon(
                  key: const ValueKey('profile-logout'),
                  onPressed: _confirmLogout,
                  icon: Icon(Icons.logout_rounded, color: colors.error),
                  label: Text(
                    'Log out',
                    style: TextStyle(color: colors.error),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileSettingsButton extends StatelessWidget {
  const ProfileSettingsButton({
    super.key,
    required this.role,
  });

  final UserRole role;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      key: const ValueKey('profile-settings-button'),
      tooltip: 'Profile & settings',
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => ProfileSettingsScreen(role: role),
          ),
        );
      },
      icon: const Icon(Icons.account_circle_outlined),
    );
  }
}

class _ProfileDetailTile extends StatelessWidget {
  const _ProfileDetailTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(value),
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.large),
      minVerticalPadding: AppSpacing.medium,
    );
  }
}

class _ProfileDetails {
  const _ProfileDetails({
    required this.name,
    required this.email,
    required this.phone,
    required this.organization,
  });

  final String name;
  final String email;
  final String phone;
  final String organization;
}

_ProfileDetails _profileFor(UserRole role) {
  return switch (role) {
    UserRole.citizen => const _ProfileDetails(
        name: 'Alex Morgan',
        email: 'alex.morgan@example.com',
        phone: '(555) 010-2041',
        organization: 'Resident • Riverton',
      ),
    UserRole.trafficAuthority => const _ProfileDetails(
        name: 'Jordan Lee',
        email: 'jordan.lee@riverton.gov',
        phone: '(555) 010-8102',
        organization: 'Traffic Operations • Riverton',
      ),
    UserRole.maintenanceTeam => const _ProfileDetails(
        name: 'Riley Chen',
        email: 'riley.chen@signalsync.demo',
        phone: '(555) 010-7734',
        organization: 'North District Field Team',
      ),
  };
}
