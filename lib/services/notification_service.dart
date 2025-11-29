// Firebase Messaging disabled - uncomment after adding google-services.json
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  // final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  // final FlutterLocalNotificationsPlugin _localNotifications =
  //     FlutterLocalNotificationsPlugin();

  String? _fcmToken;
  String? get fcmToken => _fcmToken;

  // Initialize notifications (Disabled - Firebase not configured)
  Future<void> initialize() async {
    debugPrint('NotificationService: Firebase notifications disabled');
    return;
    
    // Request permission for iOS
    // NotificationSettings settings = await _messaging.requestPermission(
    //   alert: true,
    //   announcement: false,
    //   badge: true,
    //   carPlay: false,
    //   criticalAlert: false,
    //   provisional: false,
    //   sound: true,
    // );

    // debugPrint('User granted permission: ${settings.authorizationStatus}');

    // Firebase code disabled
    // Get FCM token
    // _fcmToken = await _messaging.getToken();
    // debugPrint('FCM Token: $_fcmToken');
  }

  // All notification methods disabled - Firebase not configured
  
  // Future<void> sendTestNotification({
  //   required String title,
  //   required String body,
  // }) async {
  //   debugPrint('Notification: $title - $body');
  // }

  Future<void> subscribeToTopic(String topic) async {
    debugPrint('Subscribed to topic: $topic (Firebase disabled)');
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    debugPrint('Unsubscribed from topic: $topic (Firebase disabled)');
  }
}

// Background message handler (disabled - Firebase not configured)
// @pragma('vm:entry-point')
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   debugPrint('Background message handler: ${message.messageId}');
// }
