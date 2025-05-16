import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

class AuthLoginModel {
  late String phone;
  late String otpKey;
  late String firebaseKey;

  AuthLoginModel({
    required this.phone,
    required this.firebaseKey,
    required this.otpKey,
  });
  dio.FormData loginData() => dio.FormData.fromMap({
    'phone': phone,
    'otp_key': otpKey,
    'firebase_key': firebaseKey,
  });
  Future<bool> login() async {
    progressDialog();
    final response = await Api.dioWithOutToken
        .post(Api.login, data: loginData())
        .catchError((error) {
          Get.back();
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    Get.back();
    if (response.statusCode == 200) {
      return true;
    } else {
      Get.snackbar(
        "خطأ",
        response.statusMessage ?? "خطأ اتصل بالمسؤول",
        backgroundColor: ColorManager.red,
        colorText: ColorManager.white,
      );
      return false;
    }
  }
}
