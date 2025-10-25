import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class ChatEvent {}

class LoadMessagesEvent extends ChatEvent {
  final String jobId;
  LoadMessagesEvent(this.jobId);
}

class SendMessageEvent extends ChatEvent {
  final String content;
  SendMessageEvent(this.content);
}

// States
abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class MessagesLoaded extends ChatState {
  final List<dynamic> messages;
  MessagesLoaded(this.messages);
}

class MessageSent extends ChatState {}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}

// BLoC
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(ChatInitial()) {
    on<LoadMessagesEvent>(_onLoadMessages);
    on<SendMessageEvent>(_onSendMessage);
  }

  Future<void> _onLoadMessages(LoadMessagesEvent event, Emitter<ChatState> emit) async {
    emit(ChatLoading());
    try {
      emit(MessagesLoaded([]));
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }

  Future<void> _onSendMessage(SendMessageEvent event, Emitter<ChatState> emit) async {
    try {
      emit(MessageSent());
    } catch (e) {
      emit(ChatError(e.toString()));
    }
  }
}