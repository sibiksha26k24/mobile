import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:villagezone/app.dart';
import 'package:villagezone/core/di/app_dependencies.dart';

void main() {
  testWidgets('VillageZone renders NavigationBar on mobile width', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final deps = AppDependencies.create();
    addTearDown(deps.dispose);

    await tester.pumpWidget(VillageZoneApp(dependencies: deps));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to VillageZone'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);

    final navBar = find.byType(NavigationBar);
    await tester.tap(find.descendant(of: navBar, matching: find.text('Market')));
    await tester.pumpAndSettle();
    expect(find.text('Local Marketplace'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Services')));
    await tester.pumpAndSettle();
    expect(find.text('24x7 Emergency Helplines'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Reports')));
    await tester.pumpAndSettle();
    expect(find.text('Civic Reports'), findsOneWidget);
  });

  testWidgets('VillageZone renders NavigationRail on desktop web width', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final deps = AppDependencies.create();
    addTearDown(deps.dispose);

    await tester.pumpWidget(VillageZoneApp(dependencies: deps));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('VillageZone'), findsOneWidget);
  });
}
