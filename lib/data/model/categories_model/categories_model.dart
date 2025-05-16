import 'package:osta_app/data/hostting/api.dart';
import 'package:dio/dio.dart';

class CategoriesModel {
  late int id;
  late String icon;
  late List<SubCategoriesModel> subcategories;
  late List<TranslationsModel> translations;

  CategoriesModel({
    required this.id,
    required this.icon,
    required this.subcategories,
    required this.translations,
  });

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    List<SubCategoriesModel> subcategories = [];
    List<TranslationsModel> translations = [];
    if (json['subcategories'] != null) {
      for (var subCategory in json['subcategories']) {
        subcategories.add(SubCategoriesModel.fromJson(subCategory));
      }
    }
    if (json['translations'] != null) {
      for (var translation in json['translations']) {
        translations.add(TranslationsModel.fromJson(translation));
      }
    }
    return CategoriesModel(
      id: json['id'],
      icon: json['icon'],
      subcategories: subcategories,
      translations: translations,
    );
  }
}

class SubCategoriesModel {
  late int id;
  late int categoryId;
  late String icon;
  late List<TranslationsSubModel> translations;

  SubCategoriesModel({
    required this.id,
    required this.categoryId,
    required this.icon,
    required this.translations,
  });
  factory SubCategoriesModel.fromJson(Map<String, dynamic> json) {
    List<TranslationsSubModel> translations = [];
    if (json['translations'] != null) {
      for (var translation in json['translations']) {
        translations.add(TranslationsSubModel.fromJson(translation));
      }
    }
    return SubCategoriesModel(
      id: json['id'],
      categoryId: json['category_id'],
      icon: json['icon'],
      translations: translations,
    );
  }
}

class TranslationsModel {
  late int categoryId;
  late String name;

  TranslationsModel({required this.categoryId, required this.name});
  factory TranslationsModel.fromJson(Map<String, dynamic> json) {
    return TranslationsModel(
      categoryId: json['category_id'],
      name: json['name'],
    );
  }
}

class TranslationsSubModel {
  late int subCategoryId;
  late String name;

  TranslationsSubModel({required this.subCategoryId, required this.name});
  factory TranslationsSubModel.fromJson(Map<String, dynamic> json) {
    return TranslationsSubModel(
      subCategoryId: json['subcategory_id'],
      name: json['name'],
    );
  }
}

class CategoriesController {
  static List<CategoriesModel> categories = [];
  Future<List<CategoriesModel>> getCategories() async {
    if (categories.isNotEmpty) {
      return categories;
    }
    FormData formData = FormData.fromMap({"language_code": "ar"});
    final response = await Api.dioWithOutToken.get(
      Api.categories,
      data: formData,
    );
    categories =
        (response.data["data"] as List)
            .map((e) => CategoriesModel.fromJson(e))
            .toList();
    return categories;
  }
}
