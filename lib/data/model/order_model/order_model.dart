import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/setting/color_manager.dart';

class OrderModelWithOutTechnician {
  late int? categoryId;
  late int? city;
  late int? area;
  late String? details;
  late List<int>? subcategories;
  late List<XFile>? images;
  late double? lat;
  late double? log;

  OrderModelWithOutTechnician({
    this.area,
    this.categoryId,
    this.city,
    this.details,
    this.images,
    this.subcategories,
    this.lat,
    this.log,
  });

  Future<dio.FormData> toFormData() async {
    List<dio.MultipartFile> listImage = [];
    for (XFile element in images ?? []) {
      listImage.add(
        await dio.MultipartFile.fromFile(element.path, filename: element.name),
      );
    }
    var data = dio.FormData.fromMap({
      'category_id': categoryId,
      'governorate_id': city,
      'area_id': area,
      'details': details,
      'lat': lat,
      'long': log,
    });
    for (var i = 0; i < subcategories!.length; i++) {
      data.fields.add(
        MapEntry('subcategories[$i]', subcategories![i].toString()),
      );
    }

    for (var i = 0; i < listImage.length; i++) {
      data.files.add(MapEntry('images[$i]', listImage[i]));
    }
    return data;
  }
}

class OrderModelWithTechnician {
  late int? categoryId;
  late int? technicianID;
  late int? city;
  late int? area;
  late String? details;
  late List<int>? subcategories;
  late List<XFile>? images;
  late double? lat;
  late double? log;

  OrderModelWithTechnician({
    this.area,
    this.categoryId,
    this.city,
    this.details,
    this.images,
    this.subcategories,
    this.technicianID,
    this.lat,
    this.log,
  });

  Future<dio.FormData> toFormData() async {
    List<dio.MultipartFile> listImage = [];
    for (XFile element in images ?? []) {
      listImage.add(
        await dio.MultipartFile.fromFile(element.path, filename: element.name),
      );
    }
    var data = dio.FormData.fromMap({
      'category_id': categoryId,
      'governorate_id': city,
      'area_id': area,
      'details': details,
      'technician_id': technicianID,
      'lat': lat,
      'long': log,
    });
    for (var i = 0; i < subcategories!.length; i++) {
      data.fields.add(
        MapEntry('subcategories[$i]', subcategories![i].toString()),
      );
    }
    for (var i = 0; i < images!.length; i++) {
      data.files.add(MapEntry('images[$i]', listImage[i]));
    }
    return data;
  }
}

class OrderController {
  Future<bool> addOrder(OrderModelWithOutTechnician orderModel) async {
    var responce = await Api.dioWithToken
        .post(
          Api.addOrderWithOuTtechnician,
          data: await orderModel.toFormData(),
        )
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 201) {
      Get.back();
      Get.snackbar(
        'ملاحظة',
        'تمت اضافة الطلب بنجاح',
        backgroundColor: ColorManager.primary,
        colorText: ColorManager.white,
      );
      return true;
    } else {
      Get.snackbar(
        'خطأ',
        'هناك خطأ ما الرجاء الاتصال بالمسؤول',
        backgroundColor: ColorManager.red,
        colorText: ColorManager.white,
      );
      return false;
    }
  }

  Future<bool> addOrderWithTechnician(
    OrderModelWithTechnician orderModel,
  ) async {
    var responce = await Api.dioWithToken
        .post(Api.addOrderWithTtechnician, data: await orderModel.toFormData())
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 201) {
      Get.back();
      Get.snackbar(
        'ملاحظة',
        'تمت اضافة الطلب بنجاح',
        backgroundColor: ColorManager.primary,
        colorText: ColorManager.white,
      );
      return true;
    } else {
      Get.snackbar(
        'خطأ',
        'هناك خطأ ما الرجاء الاتصال بالمسؤول',
        backgroundColor: ColorManager.red,
        colorText: ColorManager.white,
      );
      return false;
    }
  }
}
