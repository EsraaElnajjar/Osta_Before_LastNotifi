import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';

class ReportModel {
  late int orderId;
  late String title;
  late String description;

  ReportModel({
    required this.description,
    required this.orderId,
    required this.title,
  });

  Map<String, dynamic> toJson() => {
    "order_id": orderId,
    "title": title,
    "description": description,
  };
}

class ReportController {
  Future<bool> reportService(ReportModel report) async {
    progressDialog();
    var response = await Api.dioWithToken
        .post(Api.complaints, data: report.toJson())
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: Api.complaints),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    if (response.statusCode == 200) {
      Get.back();
      Get.snackbar(
        "ملاحظة",
        response.statusMessage ?? "تم اضافة تبليغ سيتم التواصل معك قريباً",
        // backgroundColor: ColorManager.primary,
        // colorText: ColorManager.white,
      );
      return true;
    } else {
      Get.back();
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
