class Category {
  final int id;
  final String icon;
  final List<Translation> translations;
  final List<Subcategory> subcategories;

  Category({
    required this.id,
    required this.icon,
    required this.translations,
    required this.subcategories,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      icon: json['icon'],
      translations:
          (json['translations'] as List)
              .map((e) => Translation.fromJson(e))
              .toList(),
      subcategories:
          (json['subcategories'] as List)
              .map((e) => Subcategory.fromJson(e))
              .toList(),
    );
  }
}

class Translation {
  final int categoryId;
  final String name;

  Translation({required this.categoryId, required this.name});

  factory Translation.fromJson(
    Map<String, dynamic> json, {
    bool? isSubCategory,
  }) {
    String cat = 'category_id';
    if (isSubCategory ?? false) {
      cat = 'subcategory_id';
    }
    return Translation(categoryId: json[cat], name: json['name']);
  }
}

class Subcategory {
  final int id;
  final int categoryId;
  final String icon;
  final List<Translation> translations;

  Subcategory({
    required this.id,
    required this.categoryId,
    required this.icon,
    required this.translations,
  });

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(
      id: json['id'],
      categoryId: json['category_id'],
      icon: json['icon'],
      translations:
          (json['translations'] as List)
              .map((e) => Translation.fromJson(e, isSubCategory: true))
              .toList(),
    );
  }
}

///api/categories?language_code=ar
///ar , en
///without token
