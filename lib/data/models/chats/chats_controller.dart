import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/chats.dart';
import 'package:dio/dio.dart' as dio;

// /api/messages/
// /api/messages/start-conversation?conversation_id=5&user_id=2
// /api/messages/send
class ChatsController {
  final String _getMyChats = "/api/messages/";
  String _startConversationUserId(int? userId) =>
      "/api/messages/start-conversation?user_id=$userId";
  String _startConversationConversationId(int? conversationId) =>
      "/api/messages/start-conversation?conversation_id=$conversationId";
  // final String _sendMessage = "/api/messages/send";
  Future<List<Conversation>> getMyChats() async {
    var resp = await Api.dioWithToken
        .get(_getMyChats)
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: _getMyChats),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    List<Conversation> conv = [];
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        conv =
            (resp.data['data'] as List)
                .map((e) => Conversation.fromJson(e))
                .toList();
      } else {
        Get.snackbar('خطأ', resp.data['message']);
      }
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
    }
    return conv;
  }

  Future<List<Conversation>> startConversation(int id, bool withUserId) async {
    String url =
        withUserId
            ? _startConversationUserId(id)
            : _startConversationConversationId(id);
    var resp = await Api.dioWithToken
        .post(url)
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: url),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    List<Conversation> conv = [];
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        conv =
            (resp.data as List).map((e) => Conversation.fromJson(e)).toList();
      } else {
        Get.snackbar('خطأ', resp.data['message']);
      }
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
    }
    return conv;
  }
}
