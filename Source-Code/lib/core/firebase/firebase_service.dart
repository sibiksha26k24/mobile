import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';

/// Central bootstrap wrapper for Firebase Core and platform services.
///
/// Gracefully skips initialization while [DefaultFirebaseOptions] holds
/// placeholder values so the app continues running in local offline mode.
class FirebaseService {
  FirebaseService._();

  static final FirebaseService instance = FirebaseService._();

  bool _initialized = false;
  String? _initError;

  bool get isInitialized => _initialized;
  String? get initError => _initError;

  FirebaseApp? get app => _initialized ? Firebase.app() : null;
  FirebaseAuth? get auth => _initialized ? FirebaseAuth.instance : null;
  FirebaseFirestore? get firestore =>
      _initialized ? FirebaseFirestore.instance : null;
  FirebaseStorage? get storage =>
      _initialized ? FirebaseStorage.instance : null;
  FirebaseMessaging? get messaging =>
      _initialized ? FirebaseMessaging.instance : null;

  /// Attempts to initialize Firebase if valid configuration is present.
  Future<bool> initialize() async {
    if (_initialized) return true;

    if (!DefaultFirebaseOptions.isConfigured) {
      _initError =
          'Firebase options contain placeholders. Run `flutterfire configure` '
          'to connect live services.';
      if (kDebugMode) {
        debugPrint('[VillageZone] Firebase running in local mode: $_initError');
      }
      return false;
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      _initialized = true;
      _initError = null;
      return true;
    } catch (error) {
      _initialized = false;
      _initError = 'Firebase initialization failed: $error';
      if (kDebugMode) {
        debugPrint('[VillageZone] $_initError');
      }
      return false;
    }
  }
}
