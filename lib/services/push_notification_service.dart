import 'dart:developer';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Top-level background notification message handler (runs in separate isolate)
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('\n======================================================');
  debugPrint('🌙 [FID Background Notification Received]');
  debugPrint('   ├── Message ID: ${message.messageId}');
  debugPrint('   ├── Title: ${message.notification?.title ?? "No Title"}');
  debugPrint('   ├── Body: ${message.notification?.body ?? "No Body"}');
  debugPrint('   └── Data Payload: ${message.data}');
  debugPrint('======================================================\n');
}

class PushNotificationService {
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Lazy getter to prevent crashes before Firebase.initializeApp()
  FirebaseMessaging get _firebaseMessaging => FirebaseMessaging.instance;

  // Android Notification Channel for heads-up foreground notifications
  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Channel for important push notification alerts.',
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );

  /// Initialize local notification heads-up display plugin
  Future<void> _initLocalNotifications() async {
    debugPrint('[FID Step 4/7] 🔔 Initializing flutter_local_notifications...');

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

    // Create the Android notification channel
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    debugPrint('[FID Step 4/7] ✅ Local notification channel "${_channel.id}" ready.');
  }

  /// Initialize complete FID-based notification service
  Future<void> initialize() async {
    debugPrint('\n======================================================');
    debugPrint('🚀 [FID Push Notification Initialization Started]');
    debugPrint('======================================================');

    // Step 1: Verify Firebase Core
    if (Firebase.apps.isEmpty) {
      debugPrint('❌ [FID Error] Firebase is not initialized. Skipping setup.');
      return;
    }
    debugPrint('[FID Step 1/7] ✅ Firebase Core active (App: ${Firebase.app().name}).');

    try {
      // Step 2: Request user notification permissions
      debugPrint('[FID Step 2/7] 📋 Requesting user notification permissions...');
      NotificationSettings settings = await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      debugPrint('[FID Step 2/7] 🛡️ Permission Status: ${settings.authorizationStatus}');

      // Step 3: Register background message handler
      debugPrint('[FID Step 3/7] ⚙️ Registering background message handler...');
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      debugPrint('[FID Step 3/7] ✅ Background message handler registered.');

      // Step 4: Initialize local notifications for heads-up foreground display
      await _initLocalNotifications();

      // Step 5: Listen to incoming foreground messages
      debugPrint('[FID Step 5/7] 🎧 Subscribing to foreground messages...');
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint('\n------------------------------------------------------');
        debugPrint('📩 [FID Foreground Message Received]');
        debugPrint('   ├── Message ID: ${message.messageId}');
        debugPrint('   ├── Title: ${message.notification?.title ?? "No Title"}');
        debugPrint('   ├── Body: ${message.notification?.body ?? "No Body"}');
        debugPrint('   └── Data Payload: ${message.data}');
        debugPrint('------------------------------------------------------\n');

        RemoteNotification? notification = message.notification;
        AndroidNotification? android = message.notification?.android;

        // Trigger local notification pop-up with custom styling & formatting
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
                color: const Color(0xFF673AB7), // Rich Deep Purple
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
          debugPrint('📢 [Foreground Local Notification Displayed] Title: "${notification.title}"');
        }
      });

      // Step 6: Register notification tap listeners
      debugPrint('[FID Step 6/7] 🔗 Registering app launch & tap handlers...');

      // App opened from background state
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint('\n------------------------------------------------------');
        debugPrint('👆 [Notification Tapped - App Opened from Background]');
        debugPrint('   ├── Title: ${message.notification?.title}');
        debugPrint('   └── Data: ${message.data}');
        debugPrint('------------------------------------------------------\n');
      });

      // App launched from terminated state
      RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
      if (initialMessage != null) {
        debugPrint('\n------------------------------------------------------');
        debugPrint('🚀 [App Launched from Terminated State via Notification]');
        debugPrint('   ├── Title: ${initialMessage.notification?.title}');
        debugPrint('   └── Data: ${initialMessage.data}');
        debugPrint('------------------------------------------------------\n');
      }

      // Step 7: Fetch Firebase Installation ID (FID) & Subscribe to FID Topic
      debugPrint('[FID Step 7/7] 🆔 Fetching Firebase Installation ID (FID)...');
      String? fid = await getFid();

      if (fid != null) {
        final String sanitizedTopic = 'fid_${fid.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_')}';
        await _firebaseMessaging.subscribeToTopic(sanitizedTopic);
        await _firebaseMessaging.subscribeToTopic('all_devices');
        debugPrint('📡 [FID Topic Subscribed] Target Topic: "$sanitizedTopic"');
      }

      // Monitor FID lifecycle changes
      FirebaseInstallations.instance.onIdChange.listen((newFid) async {
        debugPrint('\n🆔 [FID Lifecycle Event] Installation ID updated: $newFid');
        final String newSanitizedTopic = 'fid_${newFid.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_')}';
        await _firebaseMessaging.subscribeToTopic(newSanitizedTopic);
        debugPrint('📡 Resubscribed to new FID Topic: "$newSanitizedTopic"\n');
      });

      debugPrint('======================================================');
      debugPrint('✅ [FID Notification Service Ready & Active]');
      debugPrint('======================================================\n');
    } catch (e, stackTrace) {
      debugPrint('❌ [FID Error] Exception during PushNotificationService initialization: $e');
      debugPrint('StackTrace: $stackTrace');
    }
  }

  /// Get Firebase Installation ID (FID)
  Future<String?> getFid() async {
    if (Firebase.apps.isEmpty) {
      debugPrint('⚠️ [FID Error] Firebase is not initialized. Cannot fetch FID.');
      return null;
    }

    try {
      String fid = await FirebaseInstallations.instance.getId();
      debugPrint('\n======================================================');
      debugPrint('🆔 [FIREBASE INSTALLATION ID (FID)]');
      debugPrint(fid);
      debugPrint('======================================================\n');
      log('FID: $fid');
      return fid;
    } catch (e) {
      debugPrint('❌ [FID Error] Error fetching FID: $e');
      return null;
    }
  }

  /// Get Firebase Installation Auth Token
  Future<String?> getInstallationAuthToken() async {
    if (Firebase.apps.isEmpty) return null;
    try {
      String authToken = await FirebaseInstallations.instance.getToken();
      debugPrint('🔐 [Firebase Installation Auth Token]: $authToken');
      return authToken;
    } catch (e) {
      debugPrint('❌ Error fetching Installation Auth Token: $e');
      return null;
    }
  }
}
