import 'package:dio/dio.dart' as dio;
import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/favorites/favorites.dart';
import 'package:get/get.dart';

class FavoritesController {
  final String _getFavorit = '/api/listFavorites';
  String _addFavorit(int id) => '/api/toggleFavorite?technician_id=$id';
  Future<List<Favorite>> getFavorite() async {
    List<Favorite> list = [];
    var storage = GetStorage();
    if (storage.read('to;en') == null) return list;
    var resp = await Api.dioWithToken.get(_getFavorit);
    if (resp.statusCode == 200) {
      list = (resp.data as List).map((e) => Favorite.fromJson(e)).toList();
    }
    return list;
  }

  Future<bool> addToFavorit(int id) async {
    var resp = await Api.dioWithToken.post(_addFavorit(id)).catchError((error) {
      return dio.Response(
        requestOptions: dio.RequestOptions(),
        statusCode: 500,
        statusMessage: error.response.data['message'],
      );
    });
    Get.back();
    if (resp.statusCode == 200) {
      Get.snackbar('ملاحظة', resp.data['message']);
      return true;
    } else {
      Get.snackbar('خطأ', resp.statusMessage.toString());
      return false;
    }
  }
}
