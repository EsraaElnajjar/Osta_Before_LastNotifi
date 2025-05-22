import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/categories/categories.dart';
import 'package:osta_app/data/models/status_message.dart';
import 'package:osta_app/data/setting/color_manager.dart';

class CategoryController {
  String _getCategoryUrl(String lang) => "/api/categories?language_code=$lang";
  Future<List<Category>> get() async {
    var storage = GetStorage();
    String lang = storage.read('lang') ?? "ar";
    var res = await Api.dioWithOutToken.get(_getCategoryUrl(lang)).catchError((
      error,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: _getCategoryUrl(lang)),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });
    if (res.statusCode == 200) {
      if (res.data['status']) {
        return (res.data['data'] as List)
            .map((e) => Category.fromJson(e))
            .toList();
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
