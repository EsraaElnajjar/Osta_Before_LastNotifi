import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/chats/conversation.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';

// /api/messages/
// /api/messages/start-conversation?conversation_id=5&user_id=2
// /api/messages/send
class ChatsController {
  final String _getMyChats = "/api/messages/";
  String _startConversationUserId(int? userId) =>
      "/api/messages/start-conversation?user_id=$userId";
  String _startConversationConversationId(int? conversationId) =>
      "/api/messages/start-conversation?conversation_id=$conversationId";
  String _acceptOffer(String status, int orderId) =>
      "/api/update_order_status?status=$status&order_id=$orderId";
  final String _addOffer = "/api/technician/send-offer";
  final String _sendMessage = "/api/messages/send";

  Future<List<Conversation>?> getMyChats(BuildContext context) async {
    var checkLogin = await BlocProvider.of<AuthCubit>(context).checkToken();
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
                  .map((e) => Conversation.fromJson(e, true, null, null))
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
            statusMessage: error.response.data['message'],
          ),
        );
    Conversation? conv;
    if (resp.statusCode == 200) {
      int? hasOrder =
          resp.data.containsKey('hasOrder') ? resp.data['hasOrder'] : null;
      int? orderId =
          resp.data.containsKey('order_id') ? resp.data['order_id'] : null;
      conv = Conversation.fromJson(resp.data['data'], false, hasOrder, orderId);
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
    }
    return conv;
  }

  Future<Message?> sendMessage(int id, String text, XFile? file) async {
    dio.FormData body = dio.FormData.fromMap({
      'conversation_id': id,
      'message': text,
    });
    if (file != null) {
      body.files.add(
        MapEntry('image', await dio.MultipartFile.fromFile(file.path)),
      );
    }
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

  // Future<bool> acceptOrder(int id, bool accepted) async {
  //   //progressDialog();
  //   String type = accepted ? 'confirmed' : 'canceled';
  //   var body = dio.FormData.fromMap({'order_id': id, 'status': type});
  //   var resp = await Api.dioWithToken
  //       .post(_acceptOffer(type, id), data: body)
  //       .catchError((error) {
  //         return dio.Response(
  //           requestOptions: dio.RequestOptions(),
  //           statusCode: 500,
  //           statusMessage: error.response.data['error'],
  //         );
  //       });
  //
  //   if (resp.statusCode == 200) {
  //     Get.back();
  //     Get.snackbar("ملاحظة", resp.data['message']);
  //     return true;
  //   }
  //   Get.back();
  //   Get.snackbar("خطأ", resp.statusMessage.toString());
  //   return false;
  // }
  Future<bool> acceptOrder(int id, bool accepted) async {
    // progressDialog(); ← علقيه مؤقتًا لو بيعمل مشكلة
    String type = accepted ? 'confirmed' : 'canceled';
    //String type = accepted ? 'accepted' : 'rejected';
    var body = dio.FormData.fromMap({'order_id': id, 'status': type});
    print("🌐 POST URL: ${_acceptOffer(type, id)}");
    var resp = await Api.dioWithToken
        .post(_acceptOffer(type, id), data: body)
        .catchError((error) {
      print("❌ Error: ${error.toString()}");
      return dio.Response(
        requestOptions: dio.RequestOptions(path: ''),
        statusCode: 500,
        statusMessage: error.response?.data['error']?.toString() ?? 'خطأ غير متوقع',
      );
    });

    print("🧾 Response Status Code: ${resp.statusCode}");
    print("🧾 Response Message: ${resp.statusMessage}");

    if (resp.statusCode == 200) {
      Get.back();
      Get.snackbar("ملاحظة", resp.data['message'] ?? 'تمت العملية بنجاح');
      return true;
    }

    Get.back();
    Get.snackbar("خطأ", resp.statusMessage?.toString() ?? "حدث خطأ");
    return false;
  }


  Future<bool> addOffer(int id) async {
    progressDialog();
    var body = dio.FormData.fromMap({'order_id': id});
    var resp = await Api.dioWithToken.post(_addOffer, data: body).catchError((
      error,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });

    if (resp.statusCode == 200) {
      Get.back();
      Get.snackbar("ملاحظة", resp.data['message']);
      return true;
    }
    Get.back();
    Get.snackbar("خطأ", resp.statusMessage.toString());
    return false;
  }
}
