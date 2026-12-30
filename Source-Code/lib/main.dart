import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/app_dependencies.dart';
import 'core/firebase/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final firebaseService = FirebaseService.instance;
  final firebaseReady = await firebaseService.initialize();

  final dependencies = AppDependencies.create(firebaseService: firebaseService);
  if (firebaseReady) {
    await dependencies.notificationService.initialize();
  }

  runApp(VillageZoneApp(dependencies: dependencies));
}
