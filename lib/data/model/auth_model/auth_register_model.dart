import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

class AuthRegisterModel {
  late String name;
  late String phone;
  late String type;
  late String otpKey;
  late String firebaseKey;

  AuthRegisterModel({
    required this.phone,
    required this.firebaseKey,
    required this.otpKey,
    required this.name,
    required this.type,
  });
  dio.FormData registerData() => dio.FormData.fromMap({
    'phone': phone,
    'otp_key': otpKey,
    'firebase_key': firebaseKey,
    'name': name,
    'type': type,
  });
  Future<bool> register() async {
    Get.back();
    progressDialog();
    final response = await Api.dioWithOutToken
        .post(Api.register, data: registerData())
        .catchError((error) {
          //Get.back();
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    Get.back();
    if (response.statusCode == 201) {
      return true;
    } else {
      Get.snackbar(
        "خطأ",
        response.statusMessage ?? "",
        backgroundColor: ColorManager.red,
        colorText: ColorManager.white,
      );
      return false;
    }
  }
}
