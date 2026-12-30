import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:villagezone/app.dart';
import 'package:villagezone/core/auth/user_role.dart';
import 'package:villagezone/core/di/app_dependencies.dart';
import 'package:villagezone/core/navigation/nav_destination_config.dart';

void main() {
  test('AppNavigation returns 4 items for Resident and 5 for Admin', () {
    final userItems = AppNavigation.itemsFor(UserRole.user);
    final adminItems = AppNavigation.itemsFor(UserRole.admin);

    expect(userItems.length, 4);
    expect(userItems.any((i) => i.path == AppRoutes.admin), isFalse);

    expect(adminItems.length, 5);
    expect(adminItems.any((i) => i.path == AppRoutes.admin), isTrue);
  });

  testWidgets('Resident navigating directly to /admin is redirected to /home',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final deps = AppDependencies.create(initialRole: UserRole.user);
    addTearDown(deps.dispose);

    await tester.pumpWidget(
      VillageZoneApp(dependencies: deps, initialLocation: AppRoutes.admin),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to VillageZone'), findsOneWidget);
    expect(find.text('Admin Dashboard'), findsNothing);
    expect(
      find.descendant(of: find.byType(NavigationRail), matching: find.text('Admin')),
      findsOneWidget, // Role switcher chip
    );
  });

  testWidgets('Admin accesses /admin on web sidebar and demotion redirects home',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final deps = AppDependencies.create(initialRole: UserRole.admin);
    addTearDown(deps.dispose);

    await tester.pumpWidget(
      VillageZoneApp(dependencies: deps, initialLocation: AppRoutes.admin),
    );
    await tester.pumpAndSettle();

    expect(find.text('Admin Dashboard'), findsOneWidget);
    expect(find.text('Issue Moderation Queue'), findsOneWidget);

    // Demote back to Resident while sitting on /admin.
    deps.sessionController.setRole(UserRole.user);
    await tester.pumpAndSettle();

    expect(find.text('Welcome to VillageZone'), findsOneWidget);
    expect(find.text('Admin Dashboard'), findsNothing);
  });

  testWidgets('Mobile bottom NavigationBar reflects role switch', (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final deps = AppDependencies.create(initialRole: UserRole.user);
    addTearDown(deps.dispose);

    await tester.pumpWidget(VillageZoneApp(dependencies: deps));
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);
    expect(navBar, findsOneWidget);
    expect(
      find.descendant(of: navBar, matching: find.text('Admin')),
      findsNothing,
    );

    deps.sessionController.setRole(UserRole.admin);
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: navBar, matching: find.text('Admin')),
      findsOneWidget,
    );

    await tester.tap(find.descendant(of: navBar, matching: find.text('Admin')));
    await tester.pumpAndSettle();
    expect(find.text('Admin Dashboard'), findsOneWidget);
  });
}
