import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';

// /api/messages/
// /api/messages/start-conversation?conversation_id=5&user_id=2
// /api/messages/send
class ChatsController {
  final String _getMyChats = "/api/messages/";
  String _startConversationUserId(int? userId) =>
      "/api/messages/start-conversation?user_id=$userId";
  String _startConversationConversationId(int? conversationId) =>
      "/api/messages/start-conversation?conversation_id=$conversationId";
  final String _sendMessage = "/api/messages/send";
  Future<List<Conversation>?> getMyChats() async {
    var checkLogin = await AuthCubit().checkToken();
    if (!checkLogin) {
      Get.snackbar('خطأ', 'الرجاء تسجيل الدخول لعرض المحادثات');
      return null;
    } else {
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
                  .map((e) => Conversation.fromJson(e, true))
                  .toList();
          return conv;
        } else {
          Get.snackbar('خطأ', resp.data['message']);
        }
      } else {
        Get.snackbar('خطأ', resp.statusMessage.toString());
      }
      return [];
    }
  }

  Future<Conversation?> startConversation(int id, bool withUserId) async {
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
    Conversation? conv;
    if (resp.statusCode == 200) {
      conv = Conversation.fromJson(resp.data['data'], false);
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
    }
    conv?.messages?.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return conv;
  }

  Future<Message?> sendMessage(int id, String text) async {
    dio.FormData body = dio.FormData.fromMap({
      'conversation_id': id,
      'message': text,
    });
    var resp = await Api.dioWithToken
        .post(_sendMessage, data: body)
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: _getMyChats),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return Message.fromJson(resp.data['data']);
      } else {
        Get.snackbar('خطأ', resp.data['message']);
      }
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
    }
    return null;
  }
}
