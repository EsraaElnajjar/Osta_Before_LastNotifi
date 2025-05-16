class HelpCategoryModel {
  late int id;
  late String name;

  HelpCategoryModel({
    required this.id,
    required this.name,
  });
  factory HelpCategoryModel.fromJson(Map<String, dynamic> json) {
    return HelpCategoryModel(id: json['id'], name: json['name']);
  }
}
