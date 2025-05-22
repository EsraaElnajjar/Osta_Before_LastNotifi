import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/governorates/governorates.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/data/models/status_message.dart';
import 'package:osta_app/data/setting/color_manager.dart';

class GovernoratesController {
  String _getGovernoratesUrl(String lang) =>
      "/api/governorateswithareas?language_code=$lang";
  Future<List<Governorate>> get() async {
    var storage = GetStorage();
    String lang = storage.read('lang') ?? "ar";
    var res = await Api.dioWithOutToken
        .get(_getGovernoratesUrl(lang))
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: _getGovernoratesUrl(lang)),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (res.statusCode == 200) {
      return (res.data as List).map((e) => Governorate.fromJson(e)).toList();
    } else {
      var status = StatusMessage.fromJson(res.data);
      Get.snackbar(
        'خطأ',
        status.message,
        backgroundColor: ColorManager.red,
        colorText: ColorManager.white,
      );
      return [];
    }
  }
}
