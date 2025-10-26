import 'package:sani3y/features/chat/domain/entities/message.dart';

class ChatRoom {
  final String id;
  final String jobId;
  final String clientId;
  final String handymanId;
  final String clientName;
  final String handymanName;
  final String? clientImage;
  final String? handymanImage;
  final Message? lastMessage;
  final int unreadCount;
  final DateTime createdAt;
  final DateTime updatedAt;

  ChatRoom({
    required this.id,
    required this.jobId,
    required this.clientId,
    required this.handymanId,
    required this.clientName,
    required this.handymanName,
    this.clientImage,
    this.handymanImage,
    this.lastMessage,
    this.unreadCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });
}