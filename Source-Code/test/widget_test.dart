import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:signalsync/app.dart';
import 'package:signalsync/screens/app_shell.dart';
import 'package:signalsync/theme/app_theme.dart';

void main() {
  test('public safety themes use Material 3 and shared form styles', () {
    expect(AppTheme.light.useMaterial3, isTrue);
    expect(AppTheme.dark.colorScheme.brightness, Brightness.dark);
    expect(AppTheme.light.inputDecorationTheme.filled, isTrue);
    expect(AppTheme.light.cardTheme.shape, isNotNull);
  });

  testWidgets(
    'Splash animation automatically opens the welcome screen',
    (tester) async {
      await tester.pumpWidget(const SignalSyncApp());
      expect(find.text('Clarity when every signal matters.'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 2400));
      await tester.pumpAndSettle();

      expect(find.text('Safer streets start with a signal.'), findsOneWidget);
      expect(find.text('Get started'), findsOneWidget);
      expect(find.text('Log in'), findsOneWidget);
    },
  );

  testWidgets('Reporting onboarding advances through steps into the app', (tester) async {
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
    expect(find.text('Overview'), findsOneWidget);
  });

  testWidgets('Welcome login button opens the local sign-in preview', (tester) async {
    await _pumpWelcomeScreen(tester);
    await tester.ensureVisible(find.text('Log in'));
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
  });

  testWidgets('SignalSync app shell renders navigation', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignalSyncShell()));
    expect(find.text('SignalSync'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Devices'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Device navigation renders dummy device data', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignalSyncShell()));
    await tester.tap(find.text('Devices'));
    await tester.pumpAndSettle();

    expect(find.text('Living room sensor'), findsOneWidget);
    expect(find.text('Garage beacon'), findsOneWidget);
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
