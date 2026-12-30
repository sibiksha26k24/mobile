import 'package:firebase_auth/firebase_auth.dart';

import '../errors/failure.dart';
import 'firebase_service.dart';

/// Wrapper around [FirebaseAuth] with clean error mapping and offline guards.
class FirebaseAuthService {
  FirebaseAuthService(this._firebaseService);

  final FirebaseService _firebaseService;

  bool get isAvailable => _firebaseService.auth != null;

  User? get currentUser => _firebaseService.auth?.currentUser;

  Stream<User?> get authStateChanges =>
      _firebaseService.auth?.authStateChanges() ?? const Stream<User?>.empty();

  FirebaseAuth _requireAuth() {
    final auth = _firebaseService.auth;
    if (auth == null) {
      throw const CacheFailure(
        'Firebase Authentication is not configured yet.',
      );
    }
    return auth;
  }

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      return await _requireAuth().signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw ValidationFailure(e.message ?? 'Authentication failed (${e.code}).');
    }
  }

  Future<UserCredential> registerWithEmail({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final credential = await _requireAuth().createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      if (displayName != null && displayName.trim().isNotEmpty) {
        await credential.user?.updateDisplayName(displayName.trim());
      }
      return credential;
    } on FirebaseAuthException catch (e) {
      throw ValidationFailure(e.message ?? 'Registration failed (${e.code}).');
    }
  }

  Future<UserCredential> signInAnonymously() async {
    try {
      return await _requireAuth().signInAnonymously();
    } on FirebaseAuthException catch (e) {
      throw ValidationFailure(e.message ?? 'Guest sign-in failed (${e.code}).');
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _requireAuth().sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw ValidationFailure(e.message ?? 'Could not send reset email (${e.code}).');
    }
  }

  Future<void> signOut() async {
    final auth = _firebaseService.auth;
    if (auth == null) return;
    await auth.signOut();
  }
}
