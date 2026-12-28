import 'dart:developer';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Top-level background notification message handler
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('🌙 [FID Background Notification] ID: ${message.messageId} | Title: ${message.notification?.title}');
}

class PushNotificationService {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  FirebaseMessaging get _firebaseMessaging => FirebaseMessaging.instance;

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Channel for important push notification alerts.',
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );

  Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
      macOS: initializationSettingsDarwin,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);
  }

  /// Initialize FID-based push notification listeners
  Future<void> initialize() async {
    if (Firebase.apps.isEmpty) {
      debugPrint('❌ [FID Error] Firebase is not initialized.');
      return;
    }

    try {
      // 1. Request notification permissions
      await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      // 2. Register background handler
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      // 3. Initialize local notification display
      await _initLocalNotifications();

      // 4. Foreground notification listener
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('📩 [FID Foreground Notification] Title: "${message.notification?.title}"');

        RemoteNotification? notification = message.notification;
        AndroidNotification? android = message.notification?.android;

        if (notification != null && android != null) {
          _flutterLocalNotificationsPlugin.show(
            notification.hashCode,
            notification.title,
            notification.body,
            NotificationDetails(
              android: AndroidNotificationDetails(
                _channel.id,
                _channel.name,
                channelDescription: _channel.description,
                icon: '@mipmap/ic_launcher',
                importance: Importance.max,
                priority: Priority.high,
                color: const Color(0xFF673AB7),
                styleInformation: BigTextStyleInformation(
                  notification.body ?? '',
                  htmlFormatBigText: true,
                  contentTitle: '<b>${notification.title ?? ""}</b>',
                  htmlFormatContentTitle: true,
                ),
              ),
            ),
            payload: message.data.toString(),
          );
        }
      });

      // 5. Handle app opened from notification
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('👆 [Notification Tapped] Title: ${message.notification?.title}');
      });

      // 6. Fetch FID & Subscribe to FID Topic
      String? fid = await getFid();
      if (fid != null) {
        final String sanitizedTopic = 'fid_${fid.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_')}';
        await _firebaseMessaging.subscribeToTopic(sanitizedTopic);
      }

      // Monitor FID changes
      FirebaseInstallations.instance.onIdChange.listen((newFid) async {
        final String newSanitizedTopic = 'fid_${newFid.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_')}';
        await _firebaseMessaging.subscribeToTopic(newSanitizedTopic);
      });
    } catch (e) {
      debugPrint('❌ [FID Error] Service initialization error: $e');
    }
  }

  /// Get Firebase Installation ID (FID)
  Future<String?> getFid() async {
    if (Firebase.apps.isEmpty) return null;

    try {
      String fid = await FirebaseInstallations.instance.getId();
      debugPrint('🆔 [Firebase Installation ID (FID)]: $fid');
      log('FID: $fid');
      return fid;
    } catch (e) {
      debugPrint('❌ [FID Error] Error fetching FID: $e');
      return null;
    }
  }
}
