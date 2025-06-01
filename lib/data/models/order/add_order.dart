import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';

class AddOrder {
  late int categoryId;
  late int governorateId;
  late int areaId;
  late String details;
  late List<int> subcategories;
  late List<XFile> images;
  late double lat;
  late double long;
  late String address;
  late int? technicianId;

  AddOrder({
    required this.address,
    required this.areaId,
    required this.categoryId,
    required this.details,
    required this.governorateId,
    required this.images,
    required this.lat,
    required this.long,
    required this.subcategories,
    this.technicianId,
  });

  Future<dio.FormData> getFormDataWithTechnician() async {
    var data = dio.FormData.fromMap({
      'category_id': categoryId,
      'governorate_id': governorateId,
      'area_id': areaId,
      'details': details,
      'lat': lat,
      'long': long,
      'address': address,
      'technician_id': technicianId,
    });
    for (var i = 0; i < subcategories.length; i++) {
      data.fields.add(
        MapEntry('subcategories[$i]', subcategories[i].toString()),
      );
    }
    for (var i = 0; i < images.length; i++) {
      data.files.add(
        MapEntry(
          'images[$i]',
          dio.MultipartFile.fromBytes(await images[i].readAsBytes()),
        ),
      );
    }
    return data;
  }

  Future<dio.FormData> getFormDataWithOutTechnician() async {
    var data = dio.FormData.fromMap({
      'category_id': categoryId,
      'governorate_id': governorateId,
      'area_id': areaId,
      'details': details,
      'lat': lat,
      'long': long,
      'address': address,
    });
    for (var i = 0; i < subcategories.length; i++) {
      data.fields.add(
        MapEntry('subcategories[$i]', subcategories[i].toString()),
      );
    }
    for (var i = 0; i < images.length; i++) {
      data.files.add(
        MapEntry(
          'images[$i]',
          dio.MultipartFile.fromBytes(await images[i].readAsBytes()),
        ),
      );
    }
    return data;
  }
}
