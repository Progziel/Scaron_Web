import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../core/utils/app_logger_util.dart';
import '../data/repositories/auth_repository/auth_repository.dart';
import '../initializer.dart';

class NotificationService {
  
  
  final loginRepository = sl<AuthRepository>();
  static String? fcmTokenText;
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  String notificationTitle = '';
  String notificationBody = '';

  static Future<void> init() async {
    await _requestPermission();

    // Get and store FCM token
    final fcmToken = await _messaging.getToken();
    AppLogger.info("📲 FCM Token: $fcmToken");
    fcmTokenText = fcmToken;

    // Listen to token refresh
    _messaging.onTokenRefresh.listen((newToken) async {
      AppLogger.info("🔄 FCM Token Refreshed: $newToken");
      fcmTokenText = newToken;

      if (await _isUserLoggedIn()) {
        await NotificationService().updateFcmToken(token: newToken);
      }
    });

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      AppLogger.debug("📩 Foreground message: ${message.notification?.title}");
      debugPrint(
          "Foreground message title: ${message.notification?.title ?? 'No Title'}");
      debugPrint(
          "Foreground message body: ${message.notification?.body ?? 'No Body'}");
    });

    // Handle background and terminated state messages
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      AppLogger.debug("🔗 Notification clicked: ${message.data}");
      debugPrint(
          "Opened App message title: ${message.notification?.title ?? 'No Title'}");
      debugPrint(
          "Opened App message body: ${message.notification?.body ?? 'No Body'}");
    });
  }

  static Future<void> _requestPermission() async {
    try {
      NotificationSettings settings = await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        AppLogger.info("✅ User granted notification permission");
      } else {
        AppLogger.info("❌ User declined notification permission");
      }
    } catch (e) {
      AppLogger.error("❌ Error requesting permission: $e");
    }
  }

  /// Public method to update FCM token manually (call after login)
  static Future<void> sendFcmTokenToServerIfNeeded() async {
    if (fcmTokenText != null && await _isUserLoggedIn()) {
      await NotificationService().updateFcmToken(token: fcmTokenText!);
    }
  }

  /// Send token to backend
  Future<void> updateFcmToken({required String token}) async {
    final response = await loginRepository.updateFcmToken(
      userId: localStorage.getUser()?.id ?? '',
      fcmToken: token,
    );

    if (response != null) {
      AppLogger.info('FCM TOKEN UPDATED');
    }
  }

  static Future<bool> _isUserLoggedIn() async {
    final token = localStorage.getBearerToken();
    return token.isNotEmpty;
  }
}
