import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';
import 'package:osta_app/data/hostting/api.dart';

class OrderModel {
  late int? categoryId;
  late String? city;
  late String? area;
  late String? details;
  late List<int>? subcategories;
  late List<XFile>? images;

  OrderModel({
    this.area,
    this.categoryId,
    this.city,
    this.details,
    this.images,
    this.subcategories,
  });

  dio.FormData toFormData() {
    var data = dio.FormData.fromMap({
      'category_id': categoryId,
      'city': city,
      'area': area,
      'details': details,
    });
    for (var i = 0; i < subcategories!.length; i++) {
      data.fields.add(
        MapEntry('subcategories[$i]', subcategories![i].toString()),
      );
    }
    for (var i = 0; i < images!.length; i++) {
      data.fields.add(MapEntry('images[$i]', images![i].toString()));
    }
    return data;
  }
}

class OrderController {
  Future<bool> addOrder(OrderModel orderModel) async {
    var responce = await Api.dioWithToken
        .post(Api.addOrderWithOuTtechnician, data: orderModel.toFormData())
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(path: Api.register),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          );
        });
    if (responce.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
