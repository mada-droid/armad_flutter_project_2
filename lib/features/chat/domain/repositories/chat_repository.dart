import '../entities/message.dart';
import '../entities/chat_room.dart';

abstract class ChatRepository {
  Future<List<ChatRoom>> getChatRooms();
  Future<ChatRoom> getChatRoom(String jobId, String handymanId);
  Future<List<Message>> getMessages(String chatRoomId);
  Future<Message> sendMessage(Message message);
  Future<void> markAsRead(String chatRoomId);
  Stream<Message> subscribeToMessages(String chatRoomId);
  Future<String> uploadImage(String filePath);
}
