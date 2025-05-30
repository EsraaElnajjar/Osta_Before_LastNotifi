import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/chats.dart';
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
  // final String _sendMessage = "/api/messages/send";
  Future<List<ConversationData>?> getMyChats() async {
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
      List<ConversationData> conv = [];
      if (resp.statusCode == 200) {
        if (resp.data['status']) {
          conv =
              (resp.data as List)
                  .map((e) => ConversationData.fromJson(e))
                  .toList();
        } else {
          Get.snackbar('خطأ', resp.data['message']);
        }
      } else {
        Get.snackbar('خطأ', resp.statusMessage.toString());
      }
      return conv;
    }
  }

  Future<ConversationData?> startConversation(int id, bool withUserId) async {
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
    ConversationData? conv;
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        conv = ConversationData.fromJson(resp.data['data']);
      } else {
        Get.snackbar('خطأ', resp.data['message']);
      }
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
    }
    return conv;
  }
}
