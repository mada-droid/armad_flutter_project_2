import 'dart:async';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../../../core/api/api_constants.dart';
import '../models/notification_model.dart';
import 'notification_datasource.dart';

/// Mock notification datasource for development without Firebase
class MockNotificationRemoteDataSource implements NotificationRemoteDataSource {
  final Dio client;
  final _messageController = StreamController<RemoteMessage>.broadcast();

  MockNotificationRemoteDataSource({required this.client});

  @override
  Future<void> initialize() async {
    // Mock initialization - does nothing in development mode
    print('Mock notification datasource initialized (Firebase not configured)');
  }

  @override
  Future<String?> getDeviceToken() async {
    // Return a mock token
    return 'mock-device-token-for-development';
  }

  @override
  Future<void> sendTokenToServer(String token) async {
    // Mock sending token - does nothing
    print('Mock: Token would be sent to server: $token');
  }

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await client.get(ApiConstants.notifications);
      return (response.data as List)
          .map((json) => NotificationModel.fromJson(json))
          .toList();
    } catch (e) {
      // Return empty list if server is not available
      print('Failed to fetch notifications: $e');
      return [];
    }
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    try {
      await client.put(
        ApiConstants.markAsRead.replaceAll('{id}', notificationId),
      );
    } catch (e) {
      print('Failed to mark notification as read: $e');
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await client.put('${ApiConstants.notifications}/mark-all-read');
    } catch (e) {
      print('Failed to mark all notifications as read: $e');
    }
  }

  @override
  Stream<RemoteMessage> get onMessage => _messageController.stream;
}
