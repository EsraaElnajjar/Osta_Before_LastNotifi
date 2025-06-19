import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';

class UpdateProfileTechnician {
  late String? providerType;
  late String? name;
  late int? categoryId;
  late List<int>? subcategories;
  late int? governorateId;
  late int? areaId;
  late XFile? document;
  late XFile? profileImage;
  late String? description;
  late List<int>? features;
  late List<Map<String, String>>? questions;
  late String? email;
  late String? phone;
  late String? address;
  late double? lat;
  late double? long;

  UpdateProfileTechnician({
    this.areaId,
    this.categoryId,
    this.description,
    this.document,
    this.features,
    this.governorateId,
    this.name,
    this.profileImage,
    this.providerType,
    this.questions,
    this.subcategories,
    this.address,
    this.email,
    this.lat,
    this.long,
    this.phone,
  });
  Future<dio.FormData> toFormData() async {
    dio.FormData body = dio.FormData.fromMap({
      'name': name,
      'email': email,
      'phone': phone,
      'description': description,
      'governorate_id': governorateId,
      'area_id': areaId,
      'address': address,
      'provider_type': providerType,
      'category_id': categoryId,
      'lat': lat,
      'long': long,
    });
    if (profileImage != null) {
      if (profileImage!.path.isNotEmpty) {
        body.files.add(
          MapEntry(
            'profile_image',
            await dio.MultipartFile.fromFile(profileImage!.path),
          ),
        );
      } else {
        body.files.add(
          MapEntry(
            'profile_image',
            dio.MultipartFile.fromBytes(await profileImage!.readAsBytes()),
          ),
        );
      }
    }
    if (document != null) {
      if (document!.path.isNotEmpty) {
        body.files.add(
          MapEntry(
            'document',
            await dio.MultipartFile.fromFile(document!.path),
          ),
        );
      } else {
        body.files.add(
          MapEntry(
            'document',
            dio.MultipartFile.fromBytes(await document!.readAsBytes()),
          ),
        );
      }
    }
    for (var i = 0; i < subcategories!.length; i++) {
      body.fields.add(
        MapEntry('subcategories[$i]', subcategories![i].toString()),
      );
    }
    for (var i = 0; i < features!.length; i++) {
      body.fields.add(MapEntry('features[$i]', features![i].toString()));
    }
    for (var i = 0; i < questions!.length; i++) {
      body.fields.add(
        MapEntry(
          'questions[$i][question]',
          questions![i]['question'].toString(),
        ),
      );
      body.fields.add(
        MapEntry('questions[$i][answer]', questions![i]['answer'].toString()),
      );
    }
    return body;
  }
}
