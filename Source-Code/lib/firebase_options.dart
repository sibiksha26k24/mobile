// Generated-style template for Firebase options (Android & Web).
// Replace the placeholder values below by running `flutterfire configure`
// from inside `Source-Code/` once your Firebase project is created.
// NEVER commit real private service-account keys to source control.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Default [FirebaseOptions] for VillageZone on Android and Web.
class DefaultFirebaseOptions {
  static const String _placeholderPrefix = 'YOUR_';

  /// Returns `true` only after real Firebase project credentials are configured.
  static bool get isConfigured {
    final options = currentPlatform;
    return !options.apiKey.startsWith(_placeholderPrefix) &&
        !options.projectId.startsWith(_placeholderPrefix) &&
        !options.appId.startsWith(_placeholderPrefix);
  }

  /// Selects platform-specific Firebase options (Web or Android).
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: 'YOUR_WEB_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
    storageBucket: 'YOUR_PROJECT_ID.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: 'YOUR_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.firebasestorage.app',
  );
}
