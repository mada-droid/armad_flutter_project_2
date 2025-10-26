class AppNotification {
  final String id;
  final String userId;
  final String title;
  final String body;
  final NotificationType type;
  final Map<String, dynamic>? data;
  final bool isRead;
  final DateTime createdAt;

  AppNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    this.data,
    this.isRead = false,
    required this.createdAt,
  });
}

enum NotificationType {
  newJob,
  offerReceived,
  offerAccepted,
  offerRejected,
  newMessage,
  jobCompleted,
  paymentReceived,
  reviewReceived,
  system,
}
