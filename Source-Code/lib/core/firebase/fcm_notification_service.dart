import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'firebase_service.dart';

/// Top-level background handler required by Firebase Cloud Messaging.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (kDebugMode) {
    debugPrint('[VillageZone FCM] Background message id: ${message.messageId}');
  }
}

/// Manages Firebase Cloud Messaging (Android & Web) and foreground local alerts.
class FcmNotificationService {
  FcmNotificationService(this._firebaseService);

  static const String androidChannelId = 'villagezone_alerts';
  static const String androidChannelName = 'VillageZone Alerts';
  static const String androidChannelDescription =
      'Community notices, market updates, and civic report alerts.';

  final FirebaseService _firebaseService;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  bool get isAvailable => _firebaseService.messaging != null;

  /// Requests permission, sets up Android local notification channel, and
  /// registers foreground message listeners when Firebase is initialized.
  Future<void> initialize({String? webVapidKey}) async {
    if (_initialized) return;

    final messaging = _firebaseService.messaging;
    if (messaging == null) return;

    try {
      await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (!kIsWeb) {
        await _initAndroidLocalNotifications();
        FirebaseMessaging.onBackgroundMessage(
          firebaseMessagingBackgroundHandler,
        );
      }

      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
      FirebaseMessaging.onMessageOpenedApp.listen((message) {
        if (kDebugMode) {
          debugPrint('[VillageZone FCM] Opened message: ${message.messageId}');
        }
      });

      final token = await getToken(webVapidKey: webVapidKey);
      if (kDebugMode && token != null) {
        debugPrint('[VillageZone FCM] Registration token acquired.');
      }

      _initialized = true;
    } catch (error) {
      if (kDebugMode) {
        debugPrint('[VillageZone FCM] Setup skipped: $error');
      }
    }
  }

  /// Retrieves the device FCM registration token (`webVapidKey` required on Web).
  Future<String?> getToken({String? webVapidKey}) async {
    final messaging = _firebaseService.messaging;
    if (messaging == null) return null;
    try {
      return await messaging.getToken(
        vapidKey: kIsWeb ? webVapidKey : null,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _initAndroidLocalNotifications() async {
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _localNotifications.initialize(initSettings);

    const channel = AndroidNotificationChannel(
      androidChannelId,
      androidChannelName,
      description: androidChannelDescription,
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null || kIsWeb) return;

    await _localNotifications.show(
      notification.hashCode,
      notification.title ?? 'VillageZone',
      notification.body ?? '',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          androidChannelId,
          androidChannelName,
          channelDescription: androidChannelDescription,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }
}
