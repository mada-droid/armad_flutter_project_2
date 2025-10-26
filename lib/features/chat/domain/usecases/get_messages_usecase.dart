import '../entities/message.dart';
import '../repositories/chat_repository.dart';

class GetMessagesUseCase {
  final ChatRepository repository;

  GetMessagesUseCase({required this.repository});

  Future<List<Message>> call(String chatRoomId) async {
    return await repository.getMessages(chatRoomId);
  }
}