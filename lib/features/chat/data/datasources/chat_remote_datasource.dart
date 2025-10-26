import 'package:dio/dio.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'dart:convert';
import '../../../../core/api/api_constants.dart';
import '../models/message_model.dart';
import '../models/chat_room_model.dart';

abstract class ChatRemoteDataSource {
  Future<List<ChatRoomModel>> getChatRooms();
  Future<ChatRoomModel> getChatRoom(String jobId, String handymanId);
  Future<List<MessageModel>> getMessages(String chatRoomId);
  Future<MessageModel> sendMessage(MessageModel message);
  Future<void> markAsRead(String chatRoomId);
  Stream<MessageModel> subscribeToMessages(String chatRoomId);
  Future<String> uploadImage(String filePath);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final Dio dio;
  WebSocketChannel? _channel;

  ChatRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<ChatRoomModel>> getChatRooms() async {
    final response = await dio.get(ApiConstants.chatRooms);
    return (response.data as List)
        .map((json) => ChatRoomModel.fromJson(json))
        .toList();
  }

  @override
  Future<ChatRoomModel> getChatRoom(String jobId, String handymanId) async {
    final response = await dio.get(
      '${ApiConstants.chatRooms}/$jobId/$handymanId',
    );
    return ChatRoomModel.fromJson(response.data);
  }

  @override
  Future<List<MessageModel>> getMessages(String chatRoomId) async {
    final response = await dio.get(
      '${ApiConstants.chatMessages}?chatRoomId=$chatRoomId',
    );
    return (response.data as List)
        .map((json) => MessageModel.fromJson(json))
        .toList();
  }

  @override
  Future<MessageModel> sendMessage(MessageModel message) async {
    final response = await dio.post(
      ApiConstants.sendMessage,
      data: message.toJson(),
    );
    return MessageModel.fromJson(response.data);
  }

  @override
  Future<void> markAsRead(String chatRoomId) async {
    await dio.put('${ApiConstants.chatRooms}/$chatRoomId/read');
  }

  @override
  Stream<MessageModel> subscribeToMessages(String chatRoomId) {
    _channel = WebSocketChannel.connect(
      Uri.parse('${ApiConstants.websocketUrl}/chat/$chatRoomId'),
    );

    return _channel!.stream.map((data) {
      final json = jsonDecode(data);
      return MessageModel.fromJson(json);
    });
  }

  @override
  Future<String> uploadImage(String filePath) async {
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(filePath),
    });

    final response = await dio.post(
      ApiConstants.uploadMedia,
      data: formData,
    );

    return response.data['url'];
  }

  void dispose() {
    _channel?.sink.close();
  }
}
