import '../../domain/entities/message.dart';

class MessageModel extends Message {
  MessageModel({
    required String id,
    required String chatRoomId,
    required String senderId,
    required String senderName,
    required String senderImage,
    required String receiverId,
    required String content,
    required MessageType type,
    required DateTime timestamp,
    bool isRead = false,
    String? attachmentUrl,
  }) : super(
          id: id,
          chatRoomId: chatRoomId,
          senderId: senderId,
          senderName: senderName,
          senderImage: senderImage,
          receiverId: receiverId,
          content: content,
          type: type,
          timestamp: timestamp,
          isRead: isRead,
          attachmentUrl: attachmentUrl,
        );

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'],
      chatRoomId: json['chatRoomId'],
      senderId: json['senderId'],
      senderName: json['senderName'],
      senderImage: json['senderImage'] ?? '',
      receiverId: json['receiverId'],
      content: json['content'],
      type: MessageType.values.byName(json['type']),
      timestamp: DateTime.parse(json['timestamp']),
      isRead: json['isRead'] ?? false,
      attachmentUrl: json['attachmentUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chatRoomId': chatRoomId,
      'senderId': senderId,
      'senderName': senderName,
      'senderImage': senderImage,
      'receiverId': receiverId,
      'content': content,
      'type': type.name,
      'timestamp': timestamp.toIso8601String(),
      'isRead': isRead,
      'attachmentUrl': attachmentUrl,
    };
  }
}