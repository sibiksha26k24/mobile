import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:villagezone/core/di/app_dependencies.dart';
import 'package:villagezone/core/errors/failure.dart';
import 'package:villagezone/core/firebase/firebase_service.dart';
import 'package:villagezone/firebase_options.dart';

void main() {
  test('DefaultFirebaseOptions detects placeholder configuration', () {
    expect(DefaultFirebaseOptions.isConfigured, isFalse);
  });

  test('FirebaseService skips initialization cleanly without real config', () async {
    final initialized = await FirebaseService.instance.initialize();
    expect(initialized, isFalse);
    expect(FirebaseService.instance.isInitialized, isFalse);
    expect(FirebaseService.instance.initError, isNotNull);
  });

  test('Firebase wrappers guard uninitialized access with typed Failures', () async {
    final deps = AppDependencies.create();
    addTearDown(deps.dispose);

    expect(deps.authService.isAvailable, isFalse);
    expect(deps.firestoreService.isAvailable, isFalse);
    expect(deps.storageService.isAvailable, isFalse);
    expect(deps.notificationService.isAvailable, isFalse);

    await expectLater(
      deps.authService.signInWithEmail(
        email: 'user@example.com',
        password: 'password123',
      ),
      throwsA(isA<CacheFailure>()),
    );

    await expectLater(
      deps.firestoreService.getCollection('issues'),
      throwsA(isA<CacheFailure>()),
    );

    await expectLater(
      deps.storageService.uploadDocumentBytes(
        storagePath: 'docs/sample.pdf',
        bytes: Uint8List.fromList([1, 2, 3]),
      ),
      throwsA(isA<CacheFailure>()),
    );
  });
}
