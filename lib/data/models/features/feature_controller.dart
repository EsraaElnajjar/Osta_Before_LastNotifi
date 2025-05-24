import 'package:get_storage/get_storage.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/features/features.dart';

class Featurecontroller {
  String _getFeatre(String lang) => "/api/features?language_code=$lang";
  Future<List<Features>> getFeature() async {
    var storage = GetStorage();
    var lang = storage.read('lang') ?? "ar";
    var resp = await Api.dioWithOutToken.get(_getFeatre(lang));
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return (resp.data as List).map((e) => Features.fromJson(e)).toList();
      }
    }
    return [];
  }
}
