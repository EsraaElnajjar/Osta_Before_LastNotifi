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

var a = {
  "status": true,
  "data": [
    {
      "id": 1,
      "client_id": 4,
      "technician_id": null,
      "category_id": 1,
      "governorate_id": 1,
      "area_id": 2,
      "lat": 9999,
      "long": 0,
      "details": "lattakialattakialattakia",
      "status": "pending",
      "created_at": "2025-05-19T16:41:31.000000Z",
      "updated_at": "2025-05-19T16:41:31.000000Z",
      "category": {"id": 1, "icon": "storage/categories/icons/1.svg"},
      "order_subservices": [
        {
          "id": 1,
          "order_id": 1,
          "subcategory_id": 1,
          "created_at": "2025-05-19T16:41:31.000000Z",
          "updated_at": "2025-05-19T16:41:31.000000Z",
          "subcategory": {
            "id": 1,
            "category_id": 3,
            "icon": "storage/subcategories/icons/1.svg",
          },
        },
        {
          "id": 2,
          "order_id": 1,
          "subcategory_id": 2,
          "created_at": "2025-05-19T16:41:31.000000Z",
          "updated_at": "2025-05-19T16:41:31.000000Z",
          "subcategory": {
            "id": 2,
            "category_id": 3,
            "icon": "storage/subcategories/icons/2.svg",
          },
        },
      ],
      "order_images": [],
      "offers": [],
    },
    {
      "id": 2,
      "client_id": 4,
      "technician_id": 1,
      "category_id": 1,
      "governorate_id": 1,
      "area_id": 2,
      "lat": 9999,
      "long": 99,
      "details": "lattakialattakialattakia",
      "status": "pending",
      "created_at": "2025-05-19T16:41:39.000000Z",
      "updated_at": "2025-05-19T16:41:39.000000Z",
      "category": {"id": 1, "icon": "storage/categories/icons/1.svg"},
      "order_subservices": [
        {
          "id": 3,
          "order_id": 2,
          "subcategory_id": 1,
          "created_at": "2025-05-19T16:41:39.000000Z",
          "updated_at": "2025-05-19T16:41:39.000000Z",
          "subcategory": {
            "id": 1,
            "category_id": 3,
            "icon": "storage/subcategories/icons/1.svg",
          },
        },
        {
          "id": 4,
          "order_id": 2,
          "subcategory_id": 2,
          "created_at": "2025-05-19T16:41:39.000000Z",
          "updated_at": "2025-05-19T16:41:39.000000Z",
          "subcategory": {
            "id": 2,
            "category_id": 3,
            "icon": "storage/subcategories/icons/2.svg",
          },
        },
      ],
      "order_images": [],
      "offers": [],
    },
  ],
};

class OrderResponse {
  late bool status;
  late OrderDate data;

  OrderResponse({required this.status, required this.data});

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      status: json['status'],
      data: OrderDate.fromJson(json['data']),
    );
  }
}

class OrderDate {
  late int id;
  late int clientId;
  late int? technicianId;
  late int categoryId;
  late int governorateId;
  late int areaId;
  late double long;
  late double lat;
  late String details;
  late String status;
  late DateTime createdAt;
  late DateTime updatedAt;
  late int category;
  late List<int> orderSubservices;

  OrderDate({
    required this.areaId,
    required this.categoryId,
    required this.clientId,
    required this.createdAt,
    required this.details,
    required this.governorateId,
    required this.id,
    required this.lat,
    required this.long,
    required this.status,
    required this.updatedAt,
    required this.category,
    required this.orderSubservices,
    this.technicianId,
  });

  factory OrderDate.fromJson(Map<String, dynamic> json) {
    List<int> sub = [];
    for (var element in json['order_subservices']) {
      sub.add(element['subcategory_id']);
    }
    return OrderDate(
      technicianId: json['technician_id'],
      areaId: json['area_id'],
      categoryId: json['category_id'],
      clientId: json['client_id'],
      details: json['details'],
      governorateId: json['governorate_id'],
      id: json['id'],
      lat: double.parse(json['lat'].toString()),
      long: double.parse(json['long'].toString()),
      status: json['status'],
      updatedAt: DateTime.parse(json['updated_at'].toString()),
      createdAt: DateTime.parse(json['created_at'].toString()),
      category: json['category']['id'],
      orderSubservices: sub,
    );
  }
}
