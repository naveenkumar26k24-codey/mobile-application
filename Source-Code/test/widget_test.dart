import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:signalsync/app.dart';

void main() {
  testWidgets('SignalSync app shell renders navigation', (tester) async {
    await tester.pumpWidget(const SignalSyncApp());
    expect(find.text('SignalSync'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Devices'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Device navigation renders dummy device data', (tester) async {
    await tester.pumpWidget(const SignalSyncApp());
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

    await tester.pumpWidget(const SignalSyncApp());

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });
}
