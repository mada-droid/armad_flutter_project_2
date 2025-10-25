import '../entities/message.dart';

abstract class ChatRepository {
  Future<List<Message>> getMessages(String jobId);
  Future<Message> sendMessage(Message message);
  Stream<Message> subscribeToMessages(String jobId);
}