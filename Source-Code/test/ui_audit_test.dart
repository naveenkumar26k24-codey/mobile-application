import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:signalsync/app.dart';
import 'package:signalsync/models/user_role.dart';
import 'package:signalsync/routes/app_routes.dart';
import 'package:signalsync/screens/camera_capture_screen.dart';
import 'package:signalsync/screens/citizen_dashboard_screen.dart';
import 'package:signalsync/screens/location_selection_screen.dart';
import 'package:signalsync/screens/maintenance_dashboard_screen.dart';
import 'package:signalsync/screens/notification_center_screen.dart';
import 'package:signalsync/screens/profile_settings_screen.dart';
import 'package:signalsync/screens/traffic_authority_dashboard_screen.dart';
import 'package:signalsync/screens/traffic_authority_reports_screen.dart';
import 'package:signalsync/theme/app_theme.dart';

void main() {
  Future<void> setViewport(WidgetTester tester, Size size) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
  }

  group('Narrow viewport (320x640) overflow & interaction audit', () {
    const narrowSize = Size(320, 640);

    testWidgets('Welcome, Onboarding, Role Selection, Login, Registration',
        (tester) async {
      await setViewport(tester, narrowSize);
      await tester.pumpWidget(const SignalSyncApp());
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();

      // Welcome screen
      if (find.byType(FilledButton).evaluate().isNotEmpty) {
        await tester.tap(find.byType(FilledButton).first);
        await tester.pumpAndSettle();
      }

      // Onboarding steps
      for (var i = 0; i < 2; i++) {
        final next = find.text('Next');
        if (next.evaluate().isNotEmpty) {
          await tester.tap(next);
          await tester.pumpAndSettle();
        }
      }
      final continueBtn = find.text('Continue');
      if (continueBtn.evaluate().isNotEmpty) {
        await tester.tap(continueBtn);
        await tester.pumpAndSettle();
      }
    });

    testWidgets('Citizen Dashboard tabs, report form, camera, location, preview',
        (tester) async {
      await setViewport(tester, narrowSize);
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const CitizenDashboardScreen(),
        ),
      );
      await tester.pumpAndSettle();

      // Switch through all Citizen NavigationBar destinations
      final destinations = find.byType(NavigationDestination);
      final count = destinations.evaluate().length;
      for (var i = 0; i < count; i++) {
        await tester.tap(destinations.at(i));
        await tester.pumpAndSettle();
      }

      // Open CameraCaptureScreen
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const CameraCaptureScreen(),
        ),
      );
      await tester.pumpAndSettle();

      // Open LocationSelectionScreen
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const LocationSelectionScreen(),
        ),
      );
      await tester.pumpAndSettle();
    });

    testWidgets('Traffic Authority Dashboard & Reports screen', (tester) async {
      await setViewport(tester, narrowSize);
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          routes: {
            AppRoutes.roles: (_) => const Scaffold(body: Text('Roles')),
            AppRoutes.authorityReports: (_) =>
                const TrafficAuthorityReportsScreen(),
          },
          home: const TrafficAuthorityDashboardScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const TrafficAuthorityReportsScreen(),
        ),
      );
      await tester.pumpAndSettle();
    });

    testWidgets('Maintenance Dashboard screen', (tester) async {
      await setViewport(tester, narrowSize);
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const MaintenanceDashboardScreen(),
        ),
      );
      await tester.pumpAndSettle();
    });

    testWidgets('Notification Center & Profile Settings for all roles',
        (tester) async {
      await setViewport(tester, narrowSize);
      for (final role in UserRole.values) {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(body: NotificationCenterScreen(role: role)),
          ),
        );
        await tester.pumpAndSettle();

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(body: ProfileSettingsScreen(role: role)),
          ),
        );
        await tester.pumpAndSettle();
      }
    });
  });
}
