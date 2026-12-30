import 'package:flutter/material.dart';

import 'core/constants/app_constants.dart';
import 'core/di/app_dependencies.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/presentation/pages/app_shell.dart';

/// Root Material 3 widget for VillageZone.
class VillageZoneApp extends StatefulWidget {
  const VillageZoneApp({
    super.key,
    required this.dependencies,
  });

  final AppDependencies dependencies;

  @override
  State<VillageZoneApp> createState() => _VillageZoneAppState();
}

class _VillageZoneAppState extends State<VillageZoneApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  void initState() {
    super.initState();
    widget.dependencies.homeController.load();
    widget.dependencies.marketplaceController.load();
    widget.dependencies.servicesController.load();
    widget.dependencies.issuesController.load();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: AppShell(
        dependencies: widget.dependencies,
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
