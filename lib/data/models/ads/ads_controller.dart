import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/ads/ads.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/data/models/status_message.dart';
import 'package:osta_app/data/setting/color_manager.dart';

class AdsController {
  final String _getAds = "/api/advertisements/technician";
  Future<List<Advertisement>> getAds() async {
    var resp = await Api.dioWithOutToken.get(_getAds).catchError((error) {
      return dio.Response(
        requestOptions: dio.RequestOptions(baseUrl: _getAds),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });
    if (resp.statusCode == 200) {
      return (resp.data['data'] as List)
          .map((e) => Advertisement.fromJson(e))
          .toList();
    } else {
      var status = StatusMessage.fromJson(resp.data);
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
