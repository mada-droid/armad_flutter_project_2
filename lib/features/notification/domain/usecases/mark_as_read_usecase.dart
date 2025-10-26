import '../repositories/notification_repository.dart';

class MarkAsReadUseCase {
  final NotificationRepository repository;

  MarkAsReadUseCase({required this.repository});

  Future<void> call(String notificationId) async {
    await repository.markAsRead(notificationId);
  }
}