import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:signalsync/app.dart';
import 'package:signalsync/data/maintenance_dummy_data.dart';
import 'package:signalsync/data/notification_dummy_data.dart';
import 'package:signalsync/models/signal_notification.dart';
import 'package:signalsync/models/user_role.dart';
import 'package:signalsync/routes/app_routes.dart';
import 'package:signalsync/screens/app_shell.dart';
import 'package:signalsync/screens/citizen_dashboard_screen.dart';
import 'package:signalsync/screens/login_screen.dart';
import 'package:signalsync/screens/maintenance_dashboard_screen.dart';
import 'package:signalsync/screens/maintenance_repair_update_screen.dart';
import 'package:signalsync/screens/notification_center_screen.dart';
import 'package:signalsync/screens/profile_settings_screen.dart';
import 'package:signalsync/screens/registration_screen.dart';
import 'package:signalsync/screens/traffic_authority_dashboard_screen.dart';
import 'package:signalsync/screens/traffic_authority_reports_screen.dart';
import 'package:signalsync/theme/app_theme.dart';

void main() {
  test('public safety themes use Material 3 and shared form styles', () {
    expect(AppTheme.light.useMaterial3, isTrue);
    expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    expect(AppTheme.light.inputDecorationTheme.filled, isTrue);
    expect(AppTheme.light.cardTheme.shape, isNotNull);
  });

  test('each user role maps to its own sign-in route', () {
    expect(AppRoutes.loginRouteFor(UserRole.citizen), AppRoutes.citizenLogin);
    expect(
      AppRoutes.loginRouteFor(UserRole.trafficAuthority),
      AppRoutes.authorityLogin,
    );
    expect(AppRoutes.authorityDashboard, '/traffic-authority');
    expect(AppRoutes.authorityReports, '/traffic-authority/reports');
    expect(
      AppRoutes.loginRouteFor(UserRole.maintenanceTeam),
      AppRoutes.maintenanceLogin,
    );
    expect(AppRoutes.maintenanceDashboard, '/maintenance');
  });

  testWidgets('Login validates required fields and supports password reveal', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginScreen(role: UserRole.citizen)),
    );
    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);

    await tester.ensureVisible(find.byTooltip('Show password'));
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(
      tester.widget<EditableText>(find.byType(EditableText).last).obscureText,
      isFalse,
    );
  });

  testWidgets('Forgot password displays a frontend-only reset confirmation', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginScreen(role: UserRole.citizen)),
    );
    await tester.ensureVisible(find.text('Forgot password?'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();

    final resetEmailField = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.byType(TextFormField),
    );
    await tester.enterText(resetEmailField, 'citizen@example.com');
    await tester.tap(find.text('Preview reset'));
    await tester.pumpAndSettle();

    expect(
      find.text('Password reset is a demo interaction. No email was sent.'),
      findsOneWidget,
    );
  });

  testWidgets('Valid credentials trigger only a simulated sign-in', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const LoginScreen(role: UserRole.citizen),
        routes: {
          AppRoutes.citizenDashboard: (_) => const CitizenDashboardScreen(),
        },
      ),
    );
    await tester.enterText(
      find.byType(TextFormField).first,
      'citizen@example.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'safeSignal123');
    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pumpAndSettle();

    expect(
      find.text('Demo sign-in successful. No account service was contacted.'),
      findsOneWidget,
    );
    expect(find.text('Continue'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back,'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('Traffic authority dashboard shows sample metrics and reports', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: const TrafficAuthorityDashboardScreen(),
        routes: {
          AppRoutes.authorityReports: (_) =>
              const TrafficAuthorityReportsScreen(),
        },
      ),
    );

    expect(find.text('Traffic authority'), findsOneWidget);
    expect(find.text('DEMO DATA'), findsOneWidget);
    for (final metric in {
      'Total reports': '137',
      'Verified reports': '17',
      'Assigned reports': '21',
      'Resolved reports': '43',
    }.entries) {
      expect(
        find.descendant(
          of: find.byKey(ValueKey('authority-metric-${metric.key}')),
          matching: find.text(metric.value),
        ),
        findsOneWidget,
      );
    }
    expect(find.text('Monthly report volume'), findsOneWidget);
    expect(find.text('Status distribution'), findsOneWidget);
    expect(find.text('Recent reports'), findsOneWidget);
    await tester.tap(
      find.byKey(const ValueKey('authority-notifications-button')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Traffic Authority updates • Dummy data'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('profile-settings-button')));
    await tester.pumpAndSettle();
    expect(find.text('Profile & settings'), findsOneWidget);
    expect(find.text('Traffic Authority'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('SS-2412'), findsOneWidget);
    expect(find.text('Cedar Avenue & 8th Street'), findsOneWidget);
    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();
    expect(find.text('Report management'), findsOneWidget);
    expect(find.text('Submitted reports'), findsOneWidget);
  });

  testWidgets(
    'Authority report management searches, filters, and shows details',
    (tester) async {
      _setTestViewport(tester, const Size(800, 1600));

      await tester.pumpWidget(
        const MaterialApp(home: TrafficAuthorityReportsScreen()),
      );
      expect(find.text('Showing 8 of 8 reports'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('authority-report-photo-SS-2412')),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const ValueKey('authority-report-search')),
        'Union Boulevard',
      );
      await tester.pumpAndSettle();
      expect(find.text('SS-2411'), findsOneWidget);
      expect(find.text('SS-2412'), findsNothing);

      await tester.enterText(
        find.byKey(const ValueKey('authority-report-search')),
        '',
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('authority-report-filter-verified')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Showing 1 of 8 reports'), findsOneWidget);
      expect(find.text('SS-2411'), findsOneWidget);
      expect(find.text('SS-2412'), findsNothing);

      await tester.tap(
        find.byKey(const ValueKey('authority-report-filter-all')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('authority-fault-filter')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Signal stuck on red').last);
      await tester.pumpAndSettle();
      expect(find.text('Showing 2 of 8 reports'), findsOneWidget);

      await tester.ensureVisible(find.text('Clear filters'));
      await tester.tap(find.text('Clear filters'));
      await tester.pumpAndSettle();
      final firstReport = find.byKey(
        const ValueKey('authority-report-card-SS-2412'),
      );
      await tester.ensureVisible(firstReport);
      await tester.tap(firstReport);
      await tester.pumpAndSettle();

      expect(find.text('Report details'), findsOneWidget);
      expect(
        find.text(
          'The northbound signal remains red after the cross street clears.',
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('authority-report-details-sheet')),
          matching: find.text('SIG-2412'),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('Local demo preview only.'), findsOneWidget);
      await tester.tap(find.text('Review report'));
      await tester.pumpAndSettle();
      expect(find.text('Verify report'), findsOneWidget);
      expect(find.text('120 Cedar Avenue, Riverton'), findsOneWidget);
      expect(find.byKey(const ValueKey('verify-report')), findsOneWidget);
      expect(find.byKey(const ValueKey('reject-report')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('verify-report')));
      await tester.pumpAndSettle();
      expect(
        find.text('Enter reviewer remarks before continuing.'),
        findsOneWidget,
      );
      await tester.enterText(
        find.byKey(const ValueKey('verification-remarks')),
        'Signal ID and junction details confirmed against the sample photo.',
      );
      await tester.tap(find.byKey(const ValueKey('verify-report')));
      await tester.pumpAndSettle();
      expect(find.text('Verify this report?'), findsOneWidget);
      await tester.tap(find.text('Verify report').last);
      await tester.pumpAndSettle();
      expect(find.text('SS-2412 marked verified (demo).'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('authority-report-card-SS-2412')),
          matching: find.text('Verified'),
        ),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      final reportToReject = find.byKey(
        const ValueKey('authority-report-card-SS-2407'),
      );
      await tester.ensureVisible(reportToReject);
      await tester.tap(reportToReject);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Review report'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('verification-remarks')),
        'The attached demo photo does not confirm the reported outage.',
      );
      await tester.tap(find.byKey(const ValueKey('reject-report')));
      await tester.pumpAndSettle();
      expect(find.text('Reject this report?'), findsOneWidget);
      await tester.tap(find.text('Reject report'));
      await tester.pumpAndSettle();
      expect(find.text('SS-2407 marked rejected (demo).'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('authority-report-card-SS-2407')),
          matching: find.text('Rejected'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets('Traffic authority demo sign-in opens its dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const LoginScreen(role: UserRole.trafficAuthority),
        routes: {
          AppRoutes.authorityDashboard: (_) =>
              const TrafficAuthorityDashboardScreen(),
        },
      ),
    );
    await tester.enterText(
      find.byType(TextFormField).first,
      'authority@example.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'safeSignal123');
    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Traffic authority'), findsOneWidget);
    expect(find.text('Monthly report volume'), findsOneWidget);
  });

  testWidgets('Maintenance dashboard shows task counts and navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: MaintenanceDashboardScreen()),
    );

    expect(find.text('Maintenance team'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    for (final metric in {
      'Assigned tasks': '8',
      'Pending repairs': '3',
      'Ongoing repairs': '2',
      'Completed repairs': '3',
    }.entries) {
      expect(
        find.descendant(
          of: find.byKey(ValueKey('maintenance-metric-${metric.key}')),
          matching: find.text(metric.value),
        ),
        findsOneWidget,
      );
    }

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Pending'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Pending repairs'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('maintenance-task-MT-4108')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('maintenance-tab-ongoing')));
    await tester.pumpAndSettle();
    expect(find.text('Ongoing repairs'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('maintenance-task-MT-4105')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('maintenance-task-MT-4108')),
      findsNothing,
    );

    await tester.tap(find.byKey(const ValueKey('maintenance-tab-completed')));
    await tester.pumpAndSettle();
    expect(find.text('Completed repairs'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('maintenance-task-MT-4103')),
      findsOneWidget,
    );

    await tester.tap(
      find.byKey(const ValueKey('maintenance-tab-notifications')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Maintenance Team updates • Dummy data'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('maintenance-tab-overview')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('profile-settings-button')));
    await tester.pumpAndSettle();
    expect(find.text('Riley Chen'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
  });

  test('Dummy notifications include each report state for every role', () {
    for (final role in UserRole.values) {
      final types = NotificationDummyData.forRole(role)
          .map((notification) => notification.type)
          .toSet();
      expect(types, SignalNotificationType.values.toSet());
    }
  });

  testWidgets('Notification center marks alerts read and confirms clear all', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: NotificationCenterScreen(role: UserRole.citizen)),
    );
    await tester.pumpAndSettle();

    expect(find.text('3 unread • 5 total'), findsOneWidget);
    for (final type in SignalNotificationType.values) {
      expect(find.text(type.label), findsAtLeastNWidgets(1));
    }

    await tester.tap(
      find.byKey(const ValueKey('notification-citizen-submitted')),
    );
    await tester.pumpAndSettle();
    expect(find.text('2 unread • 5 total'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('notifications-clear-all')));
    await tester.pumpAndSettle();
    expect(find.text('Clear all notifications?'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('notifications-clear-confirm')));
    await tester.pumpAndSettle();
    expect(find.text('You’re all caught up'), findsOneWidget);
    expect(find.text('0 unread • 0 total'), findsNothing);
  });

  testWidgets('Profile editing and password change use local demo feedback', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: ProfileSettingsScreen(role: UserRole.citizen)),
    );

    expect(find.text('Alex Morgan'), findsOneWidget);
    expect(find.text('alex.morgan@example.com'), findsNWidgets(2));
    await tester.tap(find.byKey(const ValueKey('profile-edit-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('profile-edit-name')),
      'Sam Rivera',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('profile-edit-save')));
    await tester.tap(find.byKey(const ValueKey('profile-edit-save')));
    await tester.pumpAndSettle();
    expect(find.text('Sam Rivera'), findsOneWidget);
    expect(find.text('Profile updated on this screen only.'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('profile-change-password')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('password-current')),
      'current123',
    );
    await tester.enterText(
      find.byKey(const ValueKey('password-new')),
      'newSignal123',
    );
    await tester.enterText(
      find.byKey(const ValueKey('password-confirm')),
      'newSignal123',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('password-change-submit')),
    );
    await tester.tap(find.byKey(const ValueKey('password-change-submit')));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Password change confirmed for this demo. No account service was contacted.',
      ),
      findsOneWidget,
    );
  });

  testWidgets(
    'Profile logout requires confirmation and returns to role selection',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const ProfileSettingsScreen(role: UserRole.maintenanceTeam),
          routes: {
            AppRoutes.roles: (_) => const Scaffold(
              body: Center(child: Text('Role selection preview')),
            ),
          },
        ),
      );
      await tester.dragUntilVisible(
        find.byKey(const ValueKey('profile-logout')),
        find.byType(ListView),
        const Offset(0, -350),
      );
      await tester.tap(find.byKey(const ValueKey('profile-logout')));
      await tester.pumpAndSettle();
      expect(find.text('Log out?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Profile & settings'), findsOneWidget);

      await tester.dragUntilVisible(
        find.byKey(const ValueKey('profile-logout')),
        find.byType(ListView),
        const Offset(0, -350),
      );
      await tester.tap(find.byKey(const ValueKey('profile-logout')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('profile-logout-confirm')));
      await tester.pumpAndSettle();
      expect(find.text('Role selection preview'), findsOneWidget);
    },
  );

  testWidgets('Maintenance demo sign-in opens the maintenance dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const LoginScreen(role: UserRole.maintenanceTeam),
        routes: {
          AppRoutes.maintenanceDashboard: (_) =>
              const MaintenanceDashboardScreen(),
        },
      ),
    );
    await tester.enterText(
      find.byType(TextFormField).first,
      'maintenance@example.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'safeSignal123');
    await tester.ensureVisible(find.text('Sign in'));
    await tester.tap(find.text('Sign in'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 650));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance team'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('Maintenance task details show report data and demo navigation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: MaintenanceDashboardScreen()),
    );
    await tester.tap(find.byKey(const ValueKey('maintenance-tab-pending')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('maintenance-task-MT-4108')));
    await tester.pumpAndSettle();

    expect(find.text('Maintenance task details'), findsOneWidget);
    expect(find.text('MT-4108'), findsNWidgets(2));
    expect(find.text('Cedar Avenue & 8th Street'), findsNWidgets(2));
    expect(
      find.text(
        'The northbound signal remains red after cross traffic clears.',
      ),
      findsOneWidget,
    );
    expect(
      find.textContaining('Prioritize this junction during peak traffic'),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('authority-report-photo-MT-4108')),
      findsOneWidget,
    );

    await tester.tap(
      find.byKey(const ValueKey('maintenance-navigation-preview')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Navigation preview'), findsOneWidget);
    expect(
      find.textContaining('No maps app was opened and GPS was not accessed.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'Repair update confirms resolution using demo-only interactions',
    (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: MaintenanceRepairUpdateScreen(
            task: MaintenanceDummyData.tasks.first,
          ),
        ),
      );

      expect(
        find.byKey(const ValueKey('repair-status-dropdown')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('repair-notes-field')), findsOneWidget);
      expect(
        find.byKey(const ValueKey('authority-report-photo-after-MT-4108')),
        findsOneWidget,
      );
      await tester.enterText(
        find.byKey(const ValueKey('repair-notes-field')),
        'Replaced controller relay and tested all signal phases.',
      );
      await tester.tap(find.byKey(const ValueKey('repair-status-dropdown')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Resolved').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('repair-update-submit')));
      await tester.pumpAndSettle();

      expect(find.text('Confirm repair completion?'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('repair-update-confirm')));
      await tester.pumpAndSettle();
      expect(
        find.text('Repair completion confirmed for this demo only.'),
        findsOneWidget,
      );
      expect(find.text('Completion confirmed'), findsOneWidget);
    },
  );

  testWidgets(
    'Citizen dashboard provides reporting, tracking, alerts, and profile tabs',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: CitizenDashboardScreen()),
      );

      expect(find.text('Welcome back,'), findsOneWidget);
      expect(find.text('Report a traffic signal'), findsOneWidget);
      expect(find.text('My reports'), findsOneWidget);

      await tester.tap(find.text('Reports'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Search and review the traffic signal issues you have reported.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Track'));
      await tester.pumpAndSettle();
      expect(find.text('Track reports'), findsOneWidget);
      final trackingCard = find.byKey(const ValueKey('tracking-card-SS-2041'));
      for (final stage in [
        'Submitted',
        'Under review',
        'Verified',
        'Assigned',
        'Resolved',
      ]) {
        expect(
          find.descendant(of: trackingCard, matching: find.text(stage)),
          findsOneWidget,
        );
      }
      expect(
        find.descendant(of: trackingCard, matching: find.text('In progress')),
        findsNWidgets(2),
      );
      final inProgressDate = MaterialLocalizations.of(
        tester.element(trackingCard),
      ).formatMediumDate(DateTime(2026, 12, 31, 10, 15));
      expect(
        find.descendant(
          of: trackingCard,
          matching: find.text('Status date: $inProgressDate'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: trackingCard,
          matching: find.text(
            'Technician is inspecting the controller and signal lamps.',
          ),
        ),
        findsOneWidget,
      );
      final resolvedTrackingCard = find.byKey(
        const ValueKey('tracking-card-SS-2019'),
      );
      await tester.dragUntilVisible(
        resolvedTrackingCard,
        find.byType(ListView),
        const Offset(0, -450),
      );
      expect(resolvedTrackingCard, findsOneWidget);

      await tester.tap(find.text('Alerts'));
      await tester.pumpAndSettle();
      expect(find.text('Notifications'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Profile & settings'), findsOneWidget);
    },
  );

  testWidgets('My reports supports search and fault-category filters', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CitizenDashboardScreen()));
    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();

    expect(find.text('SS-2041'), findsOneWidget);
    expect(find.text('Oak Street & 5th Avenue'), findsOneWidget);
    expect(find.text('Signal light not working'), findsNWidgets(2));
    expect(find.text('In progress'), findsOneWidget);
    expect(find.byIcon(Icons.calendar_today_outlined), findsAtLeastNWidgets(2));
    expect(find.byKey(const ValueKey('report-photo-SS-2041')), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('my-reports-search')),
      'riverside',
    );
    await tester.pumpAndSettle();
    expect(find.text('SS-2038'), findsOneWidget);
    expect(find.text('SS-2041'), findsNothing);

    await tester.enterText(find.byKey(const ValueKey('my-reports-search')), '');
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('report-filter-Signal stuck on red')),
    );
    await tester.pumpAndSettle();
    expect(find.text('SS-2038'), findsOneWidget);
    expect(find.text('SS-2041'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('report-filter-all')));
    await tester.pumpAndSettle();
    expect(find.text('SS-2041'), findsOneWidget);
    await tester.dragUntilVisible(
      find.text('SS-2019'),
      find.byType(ListView),
      const Offset(0, -350),
    );
    expect(find.text('SS-2019'), findsOneWidget);
  });

  testWidgets('Traffic signal report validates required details', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CitizenDashboardScreen()));
    await tester.ensureVisible(find.text('Report a traffic signal'));
    await tester.tap(find.text('Report a traffic signal').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Submit report'));
    await tester.tap(find.text('Submit report'));
    await tester.pumpAndSettle();

    expect(find.text('Enter the junction name.'), findsOneWidget);
    expect(find.text('Enter the signal ID.'), findsOneWidget);
    expect(find.text('Choose a fault type.'), findsOneWidget);
    expect(find.text('Describe the signal fault.'), findsOneWidget);
    expect(find.text('Enter the signal location.'), findsOneWidget);
  });

  testWidgets('Signal report description requires useful detail', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: CitizenDashboardScreen()));
    await tester.ensureVisible(find.text('Report a traffic signal'));
    await tester.tap(find.text('Report a traffic signal').first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.byKey(const ValueKey('report-description')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('report-description')),
      'Broken',
    );
    await tester.ensureVisible(find.text('Submit report'));
    await tester.tap(find.text('Submit report'));
    await tester.pumpAndSettle();

    expect(find.text('Add at least 10 characters of detail.'), findsOneWidget);
  });

  testWidgets('Citizen can add a local demo report from the dashboard', (
    tester,
  ) async {
    _setTestViewport(tester, const Size(800, 1600));
    await tester.pumpWidget(const MaterialApp(home: CitizenDashboardScreen()));
    await tester.ensureVisible(find.text('Report a traffic signal'));
    await tester.tap(find.text('Report a traffic signal').first);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const ValueKey('report-signal-id')));
    await tester.enterText(
      find.byKey(const ValueKey('report-signal-id')),
      'SIG-2340',
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('report-description')),
    );
    await tester.enterText(
      find.byKey(const ValueKey('report-description')),
      'The westbound signal stays red after the crossing clears.',
    );
    expect(find.text('Photo evidence (optional)'), findsOneWidget);
    expect(find.text('Choose a photo'), findsOneWidget);
    expect(find.text('Date of fault'), findsOneWidget);
    await tester.dragUntilVisible(
      find.byKey(const ValueKey('select-report-location')),
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(Scrollable),
      ),
      const Offset(0, -300),
    );
    await tester.tap(find.byKey(const ValueKey('select-report-location')));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE MAP'), findsOneWidget);
    expect(find.text('37.7749'), findsOneWidget);
    expect(find.text('-122.4194'), findsOneWidget);
    await tester.dragUntilVisible(
      find.text('Use current location'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Use current location'));
    await tester.pumpAndSettle();
    expect(
      find.text('Sample current location selected. GPS is not accessed.'),
      findsOneWidget,
    );
    await tester.dragUntilVisible(
      find.text('Use this location'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Use this location'));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<TextFormField>(find.byKey(const ValueKey('report-junction')))
          .controller!
          .text,
      'Market Street & 5th Street',
    );
    expect(
      tester
          .widget<TextFormField>(find.byKey(const ValueKey('report-location')))
          .controller!
          .text,
      '120 Market Street, San Francisco, CA',
    );
    expect(
      find.text('Selected coordinates: 37.7749, -122.4194'),
      findsOneWidget,
    );
    await tester.ensureVisible(find.byKey(const ValueKey('report-issue-type')));
    await tester.tap(find.byKey(const ValueKey('report-issue-type')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Signal light not working').last);
    await tester.pumpAndSettle();
    await tester.ensureVisible(
      find.byKey(const ValueKey('capture-with-camera')),
    );
    await tester.tap(find.byKey(const ValueKey('capture-with-camera')));
    await tester.pumpAndSettle();

    expect(find.text('DEMO CAMERA'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('capture-photo')));
    await tester.pumpAndSettle();
    expect(find.text('CAPTURED PREVIEW'), findsOneWidget);
    expect(find.text('Retake'), findsOneWidget);
    expect(find.text('Confirm photo'), findsOneWidget);

    await tester.tap(find.text('Retake'));
    await tester.pumpAndSettle();
    expect(find.text('Capture photo'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('capture-photo')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm photo'));
    await tester.pumpAndSettle();

    expect(find.text('traffic-signal-demo-capture.jpg'), findsOneWidget);
    expect(find.text('Replace'), findsOneWidget);
    expect(find.text('Remove'), findsOneWidget);
    await tester.tap(find.text('Replace'));
    await tester.pumpAndSettle();
    expect(find.text('Choose from gallery'), findsOneWidget);
    await tester.tap(find.text('Capture with camera').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('capture-photo')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm photo'));
    await tester.pumpAndSettle();

    expect(find.text('traffic-signal-demo-capture.jpg'), findsOneWidget);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a photo'), findsOneWidget);
    expect(find.text('Capture with camera'), findsOneWidget);
    await tester.ensureVisible(find.text('Submit report'));
    await tester.tap(find.text('Submit report'));
    await tester.pumpAndSettle();

    expect(find.text('Report submitted (demo)'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.textContaining('SS-DEMO-4'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SS-DEMO-4'));
    await tester.pumpAndSettle();
    expect(find.text('120 Market Street, San Francisco, CA'), findsOneWidget);
  });

  testWidgets('Citizen registration validates required fields', (tester) async {
    _setTestViewport(tester, const Size(800, 1200));
    await tester.pumpWidget(const MaterialApp(home: RegistrationScreen()));
    await tester.dragUntilVisible(
      find.text('Create account'),
      find.byType(ListView),
      const Offset(0, -350),
    );
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your name.'), findsOneWidget);
    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your phone number.'), findsOneWidget);
    expect(find.text('Enter a password.'), findsOneWidget);
    expect(find.text('Confirm your password.'), findsOneWidget);
  });

  testWidgets('Citizen registration validates formats and matching passwords', (
    tester,
  ) async {
    _setTestViewport(tester, const Size(800, 1200));
    await tester.pumpWidget(const MaterialApp(home: RegistrationScreen()));
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Taylor Citizen');
    await tester.enterText(fields.at(1), 'invalid-email');
    await tester.enterText(fields.at(2), '123');
    await tester.enterText(fields.at(3), 'safeSignal123');
    await tester.enterText(fields.at(4), 'differentPass123');
    await tester.dragUntilVisible(
      find.text('Create account'),
      find.byType(ListView),
      const Offset(0, -350),
    );
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(
      find.text('Enter a phone number with 7 to 15 digits.'),
      findsOneWidget,
    );
    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets('Valid citizen registration displays demo success dialog', (
    tester,
  ) async {
    _setTestViewport(tester, const Size(800, 1200));
    await tester.pumpWidget(const MaterialApp(home: RegistrationScreen()));
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Taylor Citizen');
    await tester.enterText(fields.at(1), 'taylor@example.com');
    await tester.enterText(fields.at(2), '+1 (555) 123-4567');
    await tester.enterText(fields.at(3), 'safeSignal123');
    await tester.enterText(fields.at(4), 'safeSignal123');
    await tester.dragUntilVisible(
      find.text('Create account'),
      find.byType(ListView),
      const Offset(0, -350),
    );
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Registration preview complete'), findsOneWidget);
    expect(
      find.text(
        'Your details passed validation. No account was created and no authentication service was contacted.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Citizen login links to registration screen', (tester) async {
    _setTestViewport(tester, const Size(800, 1200));
    await tester.pumpWidget(
      MaterialApp(
        home: const LoginScreen(role: UserRole.citizen),
        routes: {
          AppRoutes.citizenRegistration: (_) => const RegistrationScreen(),
        },
      ),
    );
    await tester.dragUntilVisible(
      find.text('Create a citizen account'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Create a citizen account'));
    await tester.pumpAndSettle();

    expect(find.text('Create your citizen account'), findsOneWidget);
  });

  testWidgets('Splash animation automatically opens the welcome screen', (
    tester,
  ) async {
    await tester.pumpWidget(const SignalSyncApp());
    expect(find.text('Clarity when every signal matters.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pumpAndSettle();

    expect(find.text('Safer streets start with a signal.'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    await tester.dragUntilVisible(
      find.text('Log in'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    expect(find.text('Log in'), findsOneWidget);
  });

  testWidgets('Reporting onboarding advances through steps into the app', (
    tester,
  ) async {
    await _pumpWelcomeScreen(tester);
    await tester.ensureVisible(find.text('Get started'));
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();

    expect(find.text('Choose the intersection'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Describe what you see'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Keep track of your report'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your role'), findsOneWidget);
  });

  testWidgets('Role selection opens the selected role sign-in preview', (
    tester,
  ) async {
    await _pumpWelcomeScreen(tester);
    await tester.dragUntilVisible(
      find.text('Log in'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Choose your role'), findsOneWidget);
    expect(find.text('Citizen'), findsOneWidget);
    expect(find.text('Traffic Authority'), findsOneWidget);
    expect(find.text('Maintenance Team'), findsOneWidget);

    await tester.tap(find.text('Traffic Authority'));
    await tester.dragUntilVisible(
      find.text('Continue as Traffic Authority'),
      find.byType(ListView),
      const Offset(0, -300),
    );
    await tester.tap(find.text('Continue as Traffic Authority'));
    await tester.pumpAndSettle();

    expect(find.text('Authority sign in'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
  });

  testWidgets('SignalSync app shell renders navigation', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignalSyncShell()));
    expect(find.text('SignalSync'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Devices'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(
      find.byKey(const ValueKey('generic-notifications-button')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Citizen updates • Dummy data'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
  });

  testWidgets('Device navigation supports search, add, and detail preview', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SignalSyncShell()));
    await tester.tap(find.text('Devices'));
    await tester.pumpAndSettle();

    expect(find.text('Living room sensor'), findsOneWidget);
    expect(find.text('Garage beacon'), findsOneWidget);

    final searchField = find.descendant(
      of: find.byKey(const ValueKey('device-search')),
      matching: find.byType(TextField),
    );
    await tester.enterText(searchField, 'Garage');
    await tester.pumpAndSettle();
    expect(find.text('Garage beacon'), findsOneWidget);
    expect(find.text('Living room sensor'), findsNothing);
    await tester.enterText(searchField, '');
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('device-add-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('device-name-field')),
      'Demo traffic gateway',
    );
    await tester.tap(find.byKey(const ValueKey('device-add-confirm')));
    await tester.pumpAndSettle();
    expect(find.text('Demo traffic gateway'), findsOneWidget);

    await tester.tap(find.text('Demo traffic gateway'));
    await tester.pumpAndSettle();
    expect(find.text('Demo traffic gateway'), findsNWidgets(2));
    expect(find.text('Device ID: demo-device-5'), findsOneWidget);
  });

  testWidgets('Generic settings toggles update local demo preferences', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SignalSyncShell()));
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<SwitchListTile>(
            find.byKey(const ValueKey('device-alerts-toggle')),
          )
          .value,
      isTrue,
    );
    await tester.tap(find.byKey(const ValueKey('device-alerts-toggle')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<SwitchListTile>(
            find.byKey(const ValueKey('device-alerts-toggle')),
          )
          .value,
      isFalse,
    );

    await tester.tap(find.byKey(const ValueKey('generic-about')));
    await tester.pumpAndSettle();
    expect(find.text('About SignalSync'), findsOneWidget);
  });

  testWidgets('Wide layout uses a navigation rail', (tester) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: SignalSyncShell()));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}

Future<void> _pumpWelcomeScreen(WidgetTester tester) async {
  await tester.pumpWidget(const SignalSyncApp());
  await tester.pump(const Duration(milliseconds: 2400));
  await tester.pumpAndSettle();
}

void _setTestViewport(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
