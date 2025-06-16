import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/auth/user_updata.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/screen/widget/progress_dialog.dart';

class AuthController {
  final String _updateUserProfile = "/api/client/update-profile";
  Future<bool> updateUserProfile(UserUpdata userData) async {
    progressDialog();
    var body = await userData.toFormData();
    var resp = await Api.dioWithToken
        .post(_updateUserProfile, data: body)
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(),
            statusCode: 500,
            statusMessage: error.response.data["error"],
          );
        });
    Get.back();
    if (resp.statusCode == 200) {
      Get.snackbar('ملاحظة', resp.data["message"]);
      return true;
    }
    Get.snackbar('خطأ', resp.statusMessage ?? "");
    return false;
  }
}
