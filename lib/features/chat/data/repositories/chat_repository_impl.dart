import '../../domain/entities/message.dart';
import '../../domain/entities/chat_room.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;

  ChatRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<ChatRoom>> getChatRooms() async {
    return await remoteDataSource.getChatRooms();
  }

  @override
  Future<ChatRoom> getChatRoom(String jobId, String handymanId) async {
    return await remoteDataSource.getChatRoom(jobId, handymanId);
  }

  @override
  Future<List<Message>> getMessages(String chatRoomId) async {
    return await remoteDataSource.getMessages(chatRoomId);
  }

  @override
  Future<Message> sendMessage(Message message) async {
    final messageModel = MessageModel(
      id: message.id,
      chatRoomId: message.chatRoomId,
      senderId: message.senderId,
      senderName: message.senderName,
      senderImage: message.senderImage,
      receiverId: message.receiverId,
      content: message.content,
      type: message.type,
      timestamp: message.timestamp,
      isRead: message.isRead,
      attachmentUrl: message.attachmentUrl,
    );
    return await remoteDataSource.sendMessage(messageModel);
  }

  @override
  Future<void> markAsRead(String chatRoomId) async {
    await remoteDataSource.markAsRead(chatRoomId);
  }

  @override
  Stream<Message> subscribeToMessages(String chatRoomId) {
    return remoteDataSource.subscribeToMessages(chatRoomId);
  }

  @override
  Future<String> uploadImage(String filePath) async {
    return await remoteDataSource.uploadImage(filePath);
  }
}
