import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../errors/failure.dart';
import 'firebase_service.dart';

/// Cross-platform (Android & Web) wrapper around [FirebaseStorage].
///
/// Uses [Uint8List] (`putData`) so document uploads work cleanly on Web
/// without depending on `dart:io`.
class FirebaseStorageService {
  FirebaseStorageService(this._firebaseService);

  final FirebaseService _firebaseService;

  bool get isAvailable => _firebaseService.storage != null;

  FirebaseStorage _requireStorage() {
    final storage = _firebaseService.storage;
    if (storage == null) {
      throw const CacheFailure('Firebase Storage is not configured yet.');
    }
    return storage;
  }

  /// Uploads raw bytes to [storagePath] and returns the public download URL.
  Future<String> uploadDocumentBytes({
    required String storagePath,
    required Uint8List bytes,
    String? contentType,
    Map<String, String>? customMetadata,
  }) async {
    try {
      final ref = _requireStorage().ref().child(storagePath);
      final metadata = SettableMetadata(
        contentType: contentType,
        customMetadata: customMetadata,
      );
      final snapshot = await ref.putData(bytes, metadata);
      return await snapshot.ref.getDownloadURL();
    } on FirebaseException catch (e) {
      throw UnexpectedFailure(e.message ?? 'Document upload failed (${e.code}).');
    }
  }

  Future<String> getDownloadUrl(String storagePath) async {
    try {
      return await _requireStorage().ref().child(storagePath).getDownloadURL();
    } on FirebaseException catch (e) {
      throw UnexpectedFailure(e.message ?? 'Could not fetch download URL (${e.code}).');
    }
  }

  Future<void> deleteFile(String storagePath) async {
    try {
      await _requireStorage().ref().child(storagePath).delete();
    } on FirebaseException catch (e) {
      throw UnexpectedFailure(e.message ?? 'Could not delete file (${e.code}).');
    }
  }
}
