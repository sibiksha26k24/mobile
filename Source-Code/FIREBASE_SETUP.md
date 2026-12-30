# Firebase Setup Guide (Android & Web)

VillageZone already includes clean, ready-to-connect service wrappers under `lib/core/firebase/`:
- `firebase_service.dart` — Safe initialization wrapper (`FirebaseCore`)
- `firebase_auth_service.dart` — Email/password, guest sign-in, password reset (`FirebaseAuth`)
- `firestore_service.dart` — Collection CRUD & real-time streams (`CloudFirestore`)
- `firebase_storage_service.dart` — Cross-platform `Uint8List` uploads (`FirebaseStorage`, Android & Web)
- `fcm_notification_service.dart` — Push permissions, token helper, Android foreground channel & Web guard (`FirebaseMessaging`)

While placeholder values remain in `lib/firebase_options.dart`, the app runs cleanly in **local offline mode** without crashing.

## Connect a Live Firebase Project

1. **Install Firebase & FlutterFire CLIs** (once per machine):
   ```powershell
   npm install -g firebase-tools
   dart pub global activate flutterfire_cli
   ```
2. **Sign in & generate platform config** (run inside `Source-Code/`):
   ```powershell
   firebase login
   flutterfire configure --platforms=android,web
   ```
   This updates `lib/firebase_options.dart` and places `android/app/google-services.json`.
   - `android/app/build.gradle` **automatically** applies `com.google.gms.google-services` as soon as `android/app/google-services.json` exists.
3. **Update Web FCM Service Worker**:
   Copy your Web config values into [web/firebase-messaging-sw.js](./web/firebase-messaging-sw.js), and pass your Web Push VAPID key when calling `dependencies.notificationService.initialize(webVapidKey: '<YOUR_VAPID_KEY>')`.
4. **Enable products in Firebase Console**:
   - Authentication (Email/Password & Anonymous as needed)
   - Cloud Firestore (create database & configure security rules)
   - Firebase Storage (enable bucket & configure rules)
   - Cloud Messaging (Web Push certificates for Web notifications)
5. **Security note**: Never commit service-account private keys or `.env` secrets.
