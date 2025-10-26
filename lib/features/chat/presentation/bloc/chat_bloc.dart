import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import '../../domain/entities/message.dart';
import '../../domain/entities/chat_room.dart';
import '../../domain/usecases/get_chat_rooms_usecase.dart';
import '../../domain/usecases/get_messages_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import '../../domain/repositories/chat_repository.dart';

// Events
abstract class ChatEvent {}

class LoadChatRoomsEvent extends ChatEvent {}

class LoadMessagesEvent extends ChatEvent {
  final String chatRoomId;
  LoadMessagesEvent(this.chatRoomId);
}

class SendMessageEvent extends ChatEvent {
  final Message message;
  SendMessageEvent(this.message);
}

class SubscribeToMessagesEvent extends ChatEvent {
  final String chatRoomId;
  SubscribeToMessagesEvent(this.chatRoomId);
}

class NewMessageReceivedEvent extends ChatEvent {
  final Message message;
  NewMessageReceivedEvent(this.message);
}

class MarkAsReadEvent extends ChatEvent {
  final String chatRoomId;
  MarkAsReadEvent(this.chatRoomId);
}

class SendImageEvent extends ChatEvent {
  final String chatRoomId;
  final String imagePath;
  final String senderId;
  final String receiverId;
  SendImageEvent({
    required this.chatRoomId,
    required this.imagePath,
    required this.senderId,
    required this.receiverId,
  });
}

// States
abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatRoomsLoaded extends ChatState {
  final List<ChatRoom> chatRooms;
  ChatRoomsLoaded(this.chatRooms);
}

class MessagesLoaded extends ChatState {
  final List<Message> messages;
  MessagesLoaded(this.messages);
}

class MessageSent extends ChatState {
  final Message message;
  MessageSent(this.message);
}

class ImageUploading extends ChatState {}

class ImageUploaded extends ChatState {
  final String imageUrl;
  ImageUploaded(this.imageUrl);
}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}

// BLoC
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetChatRoomsUseCase getChatRoomsUseCase;
  final GetMessagesUseCase getMessagesUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final ChatRepository chatRepository;
  
  StreamSubscription<Message>? _messageSubscription;
  List<Message> _currentMessages = [];

  ChatBloc({
    required this.getChatRoomsUseCase,
    required this.getMessagesUseCase,
    required this.sendMessageUseCase,
    required this.chatRepository,
  }) : super(ChatInitial()) {
    on<LoadChatRoomsEvent>(_onLoadChatRooms);
    on<LoadMessagesEvent>(_onLoadMessages);
    on<SendMessageEvent>(_onSendMessage);
    on<SubscribeToMessagesEvent>(_onSubscribeToMessages);
    on<NewMessageReceivedEvent>(_onNewMessageReceived);
    on<MarkAsReadEvent>(_onMarkAsRead);
    on<SendImageEvent>(_onSendImage);
  }

  Future<void> _onLoadChatRooms(
    LoadChatRoomsEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      final chatRooms = await getChatRoomsUseCase();
      emit(ChatRoomsLoaded(chatRooms));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onLoadMessages(
    LoadMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());
    try {
      _currentMessages = await getMessagesUseCase(event.chatRoomId);
      emit(MessagesLoaded(_currentMessages));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      final message = await sendMessageUseCase(event.message);
      _currentMessages.add(message);
      emit(MessageSent(message));
      emit(MessagesLoaded(List.from(_currentMessages)));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onSubscribeToMessages(
    SubscribeToMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    await _messageSubscription?.cancel();
    _messageSubscription = chatRepository
        .subscribeToMessages(event.chatRoomId)
        .listen((message) {
      add(NewMessageReceivedEvent(message));
    });
  }

  void _onNewMessageReceived(
    NewMessageReceivedEvent event,
    Emitter<ChatState> emit,
  ) {
    _currentMessages.add(event.message);
    emit(MessagesLoaded(List.from(_currentMessages)));
  }

  Future<void> _onMarkAsRead(
    MarkAsReadEvent event,
    Emitter<ChatState> emit,
  ) async {
    try {
      await chatRepository.markAsRead(event.chatRoomId);
    } catch (e) {
      // Silent fail
    }
  }

  Future<void> _onSendImage(
    SendImageEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(ImageUploading());
    try {
      final imageUrl = await chatRepository.uploadImage(event.imagePath);
      emit(ImageUploaded(imageUrl));
      
      // Send message with image
      final message = Message(
        id: '',
        chatRoomId: event.chatRoomId,
        senderId: event.senderId,
        senderName: '',
        senderImage: '',
        receiverId: event.receiverId,
        content: 'Image',
        type: MessageType.image,
        timestamp: DateTime.now(),
        attachmentUrl: imageUrl,
      );
      
      add(SendMessageEvent(message));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
}