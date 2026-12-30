import 'package:flutter/foundation.dart';

import 'user_role.dart';

/// Holds the active user role for role-based navigation and guards.
///
/// Defaults to [UserRole.user]. Wire [setRole] to Firebase Auth custom claims
/// or a Firestore user document when live authentication is enabled.
class SessionController extends ChangeNotifier {
  SessionController({UserRole initialRole = UserRole.user})
      : _role = initialRole;

  UserRole _role;

  UserRole get role => _role;
  bool get isAdmin => _role.isAdmin;

  void setRole(UserRole nextRole) {
    if (_role == nextRole) return;
    _role = nextRole;
    notifyListeners();
  }

  void toggleRole() {
    setRole(isAdmin ? UserRole.user : UserRole.admin);
  }
}
