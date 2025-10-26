import '../entities/chat_room.dart';
import '../repositories/chat_repository.dart';

class GetChatRoomsUseCase {
  final ChatRepository repository;

  GetChatRoomsUseCase({required this.repository});

  Future<List<ChatRoom>> call() async {
    return await repository.getChatRooms();
  }
}