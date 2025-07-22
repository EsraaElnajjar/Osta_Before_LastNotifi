class ClientModel {
  final int id;
  final String name;
  final String? phone;
  final String? profileImage;

  ClientModel({
    required this.id,
    required this.name,
    this.phone,
    this.profileImage,
  });

  factory ClientModel.fromJson(Map<String, dynamic> json) {
    return ClientModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      profileImage: json['profile_image'],
    );
  }
}
