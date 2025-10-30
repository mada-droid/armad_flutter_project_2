import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../../../core/api/api_constants.dart';
import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<void> initialize();
  Future<String?> getDeviceToken();
  Future<void> sendTokenToServer(String token);
  Future<List<NotificationModel>> getNotifications();
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  Stream<RemoteMessage> get onMessage;
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final Dio client; // CHANGED FROM 'dio' to 'client'
  final FirebaseMessaging firebaseMessaging;
  final FlutterLocalNotificationsPlugin localNotifications;

  NotificationRemoteDataSourceImpl({
    required this.client,
    required this.firebaseMessaging,
    required this.localNotifications,
  });

  @override
  Future<void> initialize() async {
    await firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    final token = await getDeviceToken();
    if (token != null) {
      await sendTokenToServer(token);
    }

    firebaseMessaging.onTokenRefresh.listen((token) {
      sendTokenToServer(token);
    });
  }

  @override
  Future<String?> getDeviceToken() async {
    return await firebaseMessaging.getToken();
  }

  @override
  Future<void> sendTokenToServer(String token) async {
    try {
      await client.post('/notifications/register-device', data: {'token': token});
    } catch (e) {
      // Silent fail for demo
    }
  }

  @override
  Future<List<NotificationModel>> getNotifications() async {
    final response = await client.get(ApiConstants.notifications);
    return (response.data as List)
        .map((json) => NotificationModel.fromJson(json))
        .toList();
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await client.put(
      ApiConstants.markAsRead.replaceAll('{id}', notificationId),
    );
  }

  @override
  Future<void> markAllAsRead() async {
    await client.put('${ApiConstants.notifications}/mark-all-read');
  }

  @override
  Stream<RemoteMessage> get onMessage => FirebaseMessaging.onMessage;

  void _handleForegroundMessage(RemoteMessage message) {
    _showLocalNotification(message);
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      'sani3y_channel',
      'Sani3y Notifications',
      channelDescription: 'Notifications for Sani3y app',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails();
    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await localNotifications.show(
      message.hashCode,
      message.notification?.title ?? 'New Notification',
      message.notification?.body ?? '',
      notificationDetails,
      payload: message.data.toString(),
    );
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background message
}