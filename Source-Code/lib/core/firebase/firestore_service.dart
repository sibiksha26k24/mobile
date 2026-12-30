import 'package:cloud_firestore/cloud_firestore.dart';

import '../errors/failure.dart';
import 'firebase_service.dart';

/// Collection names shared across VillageZone Firestore repositories.
abstract final class FirestoreCollections {
  static const String announcements = 'announcements';
  static const String products = 'products';
  static const String services = 'services';
  static const String issues = 'issues';
  static const String users = 'users';
}

/// Reusable wrapper around [FirebaseFirestore] with safe initialization checks.
class FirestoreService {
  FirestoreService(this._firebaseService);

  final FirebaseService _firebaseService;

  bool get isAvailable => _firebaseService.firestore != null;

  FirebaseFirestore _requireDb() {
    final db = _firebaseService.firestore;
    if (db == null) {
      throw const CacheFailure('Cloud Firestore is not configured yet.');
    }
    return db;
  }

  CollectionReference<Map<String, dynamic>> collection(String path) {
    return _requireDb().collection(path);
  }

  Future<List<Map<String, dynamic>>> getCollection(String path) async {
    final snapshot = await collection(path).get();
    return snapshot.docs
        .map((doc) => {'id': doc.id, ...doc.data()})
        .toList();
  }

  Stream<List<Map<String, dynamic>>> watchCollection(String path) {
    final db = _firebaseService.firestore;
    if (db == null) return const Stream.empty();
    return db.collection(path).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => {'id': doc.id, ...doc.data()})
              .toList(),
        );
  }

  Future<DocumentReference<Map<String, dynamic>>> addDocument(
    String path,
    Map<String, dynamic> data,
  ) {
    return collection(path).add(data);
  }

  Future<void> setDocument(
    String path,
    String id,
    Map<String, dynamic> data, {
    bool merge = true,
  }) {
    return collection(path).doc(id).set(data, SetOptions(merge: merge));
  }

  Future<void> updateDocument(
    String path,
    String id,
    Map<String, dynamic> data,
  ) {
    return collection(path).doc(id).update(data);
  }

  Future<void> deleteDocument(String path, String id) {
    return collection(path).doc(id).delete();
  }
}
