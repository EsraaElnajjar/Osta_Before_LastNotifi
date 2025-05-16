import 'package:osta_app/data/hostting/api.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';

class AuthVerifyOtpModel {
  late String code;
  late String phone;

  AuthVerifyOtpModel({required this.phone, required this.code});
  dio.FormData verifyOtpData() =>
      dio.FormData.fromMap({'phone': phone, 'code': code});

  Future<bool> login() async {
    final response = await Api.dioWithOutToken.post(
      Api.register,
      data: verifyOtpData(),
    );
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
