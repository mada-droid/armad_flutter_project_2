import '../../domain/entities/chat_room.dart';
import '../../domain/entities/message.dart';
import 'message_model.dart';

class ChatRoomModel extends ChatRoom {
  ChatRoomModel({
    required String id,
    required String jobId,
    required String clientId,
    required String handymanId,
    required String clientName,
    required String handymanName,
    String? clientImage,
    String? handymanImage,
    Message? lastMessage,
    int unreadCount = 0,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          id: id,
          jobId: jobId,
          clientId: clientId,
          handymanId: handymanId,
          clientName: clientName,
          handymanName: handymanName,
          clientImage: clientImage,
          handymanImage: handymanImage,
          lastMessage: lastMessage,
          unreadCount: unreadCount,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) {
    return ChatRoomModel(
      id: json['id'],
      jobId: json['jobId'],
      clientId: json['clientId'],
      handymanId: json['handymanId'],
      clientName: json['clientName'],
      handymanName: json['handymanName'],
      clientImage: json['clientImage'],
      handymanImage: json['handymanImage'],
      lastMessage: json['lastMessage'] != null
          ? MessageModel.fromJson(json['lastMessage'])
          : null,
      unreadCount: json['unreadCount'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}