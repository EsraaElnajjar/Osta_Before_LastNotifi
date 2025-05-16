import 'package:osta_app/data/hostting/api.dart';
import 'package:get/get.dart';

class AuthLogoutModel {
  Future<bool> login() async {
    final response = await Api.dioWithToken.post(Api.login);
    if (response.statusCode == 200) {
      return true;
    } else {
      Get.snackbar(
        response.statusCode.toString(),
        response.statusMessage ?? "خطأ اتصل بالمسؤول",
      );
      return false;
    }
  }
}
