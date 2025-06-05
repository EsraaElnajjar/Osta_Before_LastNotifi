import 'package:osta_app/data/models/technicians/technicians_profile.dart';

class OrderDetails {
  //bool status;
  Data data;

  OrderDetails({
    //required this.status,
    required this.data,
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
      // status: json['status'],
      data: Data.fromJson(json),
    );
  }
}

class Data {
  int id;
  int clientId;
  int technicianId;
  int categoryId;
  int governorateId;
  int areaId;
  double lat;
  double long;
  String address;
  String details;
  String status;
  String createdAt;
  String updatedAt;
  TechnicianProfile technician;
  Category category;
  List<OrderSubservice> orderSubservices;
  List<OrderImage> orderImages;
  List<Offer> offers;

  Data({
    required this.id,
    required this.clientId,
    required this.technicianId,
    required this.categoryId,
    required this.governorateId,
    required this.areaId,
    required this.lat,
    required this.long,
    required this.address,
    required this.details,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.technician,
    required this.category,
    required this.orderSubservices,
    required this.orderImages,
    required this.offers,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      id: json['id'],
      clientId: json['client_id'],
      technicianId: json['technician_id'],
      categoryId: json['category_id'],
      governorateId: json['governorate_id'],
      areaId: json['area_id'],
      lat: json['lat'].toDouble(),
      long: json['long'].toDouble(),
      address: json['address'],
      details: json['details'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      technician: TechnicianProfile.fromJson(json['technician']),
      category: Category.fromJson(json['category']),
      orderSubservices:
          (json['order_subservices'] as List)
              .map((e) => OrderSubservice.fromJson(e))
              .toList(),
      orderImages:
          (json['order_images'] as List)
              .map((e) => OrderImage.fromJson(e))
              .toList(),
      offers: (json['offers'] as List).map((e) => Offer.fromJson(e)).toList(),
    );
  }
}

// class Technician {
//   int id;
//   int userId;
//   String providerType;
//   String document;
//   int isApproved;
//   String profileImage;
//   String description;
//   String createdAt;
//   String updatedAt;
//   User user;

//   Technician({
//     required this.id,
//     required this.userId,
//     required this.providerType,
//     required this.document,
//     required this.isApproved,
//     required this.profileImage,
//     required this.description,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.user,
//   });

//   factory Technician.fromJson(Map<String, dynamic> json) {
//     return Technician(
//       id: json['id'],
//       userId: json['user_id'],
//       providerType: json['provider_type'],
//       document: json['document'],
//       isApproved: json['is_approved'],
//       profileImage: json['profile_image'],
//       description: json['description'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       user: User.fromJson(json['user']),
//     );
//   }
// }

class User {
  int id;
  String name;
  String email;
  String phone;
  String profileImage;
  String role;
  String firebaseKey;
  String otpKey;
  int deleted;
  String? emailVerifiedAt;
  String createdAt;
  String updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.role,
    required this.firebaseKey,
    required this.otpKey,
    required this.deleted,
    this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profile_image'],
      role: json['role'],
      firebaseKey: json['firebase_key'],
      otpKey: json['otp_key'],
      deleted: json['deleted'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class Category {
  int id;
  String icon;
  List<Translation> translations;

  Category({required this.id, required this.icon, required this.translations});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      icon: json['icon'],
      translations:
          (json['translations'] as List)
              .map((e) => Translation.fromJson(e))
              .toList(),
    );
  }
}

class Translation {
  int id;
  int categoryId;
  String languageCode;
  String name;

  Translation({
    required this.id,
    required this.categoryId,
    required this.languageCode,
    required this.name,
  });

  factory Translation.fromJson(
    Map<String, dynamic> json, {
    bool? isSubCategory,
  }) {
    return Translation(
      id: json['id'],
      categoryId:
          isSubCategory ?? false ? json['subcategory_id'] : json['category_id'],
      languageCode: json['language_code'],
      name: json['name'],
    );
  }
}

class OrderSubservice {
  int id;
  int orderId;
  int subcategoryId;
  String createdAt;
  String updatedAt;
  Subcategory subcategory;

  OrderSubservice({
    required this.id,
    required this.orderId,
    required this.subcategoryId,
    required this.createdAt,
    required this.updatedAt,
    required this.subcategory,
  });

  factory OrderSubservice.fromJson(Map<String, dynamic> json) {
    return OrderSubservice(
      id: json['id'],
      orderId: json['order_id'],
      subcategoryId: json['subcategory_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      subcategory: Subcategory.fromJson(json['subcategory']),
    );
  }
}

class Subcategory {
  int id;
  int categoryId;
  String icon;
  List<Translation> translations;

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

class OrderImage {
  int id;
  int orderId;
  String imagePath;
  String createdAt;
  String updatedAt;

  OrderImage({
    required this.id,
    required this.orderId,
    required this.imagePath,
    required this.createdAt,
    required this.updatedAt,
  });

  factory OrderImage.fromJson(Map<String, dynamic> json) {
    return OrderImage(
      id: json['id'],
      orderId: json['order_id'],
      imagePath: json['image_path'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class Offer {
  int id;
  int orderId;
  int technicianId;
  String status;
  String? note;
  String createdAt;
  String updatedAt;
  TechnicianProfile technician;

  Offer({
    required this.id,
    required this.orderId,
    required this.technicianId,
    required this.status,
    this.note,
    required this.createdAt,
    required this.updatedAt,
    required this.technician,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      orderId: json['order_id'],
      technicianId: json['technician_id'],
      status: json['status'],
      note: json['note'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      technician: TechnicianProfile.fromJson(json['technician']),
    );
  }
}
