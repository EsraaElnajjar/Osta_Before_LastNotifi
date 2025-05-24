import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/chats.dart';

class ChatsController {
  final String _getMyChats = "/api/messages/";
  Future<List<Conversation>> getMyChats() async {
    var resp = await Api.dioWithToken.get(_getMyChats);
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
