import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';

class ServiseProviderModel {
  late String? providerType;
  late String? name;
  late int? categoryId;
  late List<int>? subcategories;
  late int? governorateId;
  late int? areaId;
  late List<XFile>? document;
  late XFile? profileImage;
  late String? description;
  late List<int>? features;
  late List<Map<String, String>>? questions;

  ServiseProviderModel({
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
  });

  dio.FormData toFormData() {
    return dio.FormData.fromMap({
      'provider_type': providerType,
      'name': name,
      'category_id': categoryId,
      'governorate_id': governorateId,
      'area_id': areaId,
      'document': document,
      'profile_image': profileImage,
      'description': description,
      'subcategories': subcategories,
      'features': features,
      'questions': questions,
    });
  }
}
