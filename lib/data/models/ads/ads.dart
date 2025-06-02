class Advertisement {
  final int id;
  final int technicianId;
  final String image;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Technician technician;
  final String type;

  Advertisement({
    required this.id,
    required this.technicianId,
    required this.image,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    required this.technician,
    required this.type,
  });

  factory Advertisement.fromJson(Map<String, dynamic> json) {
    return Advertisement(
      id: json['id'],
      technicianId: json['technician_id'],
      image: json['image'],
      isActive: json['is_active'] == 1,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      technician: Technician.fromJson(json['technician']),
      type: json['type'],
    );
  }
}

class Technician {
  final int id;
  final int userId;
  final String providerType;
  final String document;
  final bool isApproved;
  final String profileImage;
  final String description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final User user;

  Technician({
    required this.id,
    required this.userId,
    required this.providerType,
    required this.document,
    required this.isApproved,
    required this.profileImage,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.user,
  });

  factory Technician.fromJson(Map<String, dynamic> json) {
    return Technician(
      id: json['id'],
      userId: json['user_id'],
      providerType: json['provider_type'],
      document: json['document'],
      isApproved: json['is_approved'] == 1,
      profileImage: json['profile_image'],
      description: json['description'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: User.fromJson(json['user']),
    );
  }
}

class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], name: json['name']);
  }
}
