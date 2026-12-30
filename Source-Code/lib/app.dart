import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/auth/session_controller.dart';
import 'core/constants/app_constants.dart';
import 'core/di/app_dependencies.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/controllers/home_controller.dart';
import 'features/issues/presentation/controllers/issues_controller.dart';
import 'features/marketplace/presentation/controllers/marketplace_controller.dart';
import 'features/services/presentation/controllers/services_controller.dart';

/// Root Material 3 widget wired with Provider and role-based GoRouter navigation.
class VillageZoneApp extends StatefulWidget {
  const VillageZoneApp({
    super.key,
    required this.dependencies,
    this.initialLocation = '/home',
  });

  final AppDependencies dependencies;
  final String initialLocation;

  @override
  State<VillageZoneApp> createState() => _VillageZoneAppState();
}

class _VillageZoneAppState extends State<VillageZoneApp> {
  ThemeMode _themeMode = ThemeMode.light;
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter(
      sessionController: widget.dependencies.sessionController,
      onToggleTheme: _toggleTheme,
      initialLocation: widget.initialLocation,
    );
    widget.dependencies.homeController.load();
    widget.dependencies.marketplaceController.load();
    widget.dependencies.servicesController.load();
    widget.dependencies.issuesController.load();
  }

  @override
  void dispose() {
    _appRouter.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    final deps = widget.dependencies;
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SessionController>.value(
          value: deps.sessionController,
        ),
        ChangeNotifierProvider<HomeController>.value(
          value: deps.homeController,
        ),
        ChangeNotifierProvider<MarketplaceController>.value(
          value: deps.marketplaceController,
        ),
        ChangeNotifierProvider<ServicesController>.value(
          value: deps.servicesController,
        ),
        ChangeNotifierProvider<IssuesController>.value(
          value: deps.issuesController,
        ),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: _themeMode,
        routerConfig: _appRouter.router,
      ),
    );
  }
}
