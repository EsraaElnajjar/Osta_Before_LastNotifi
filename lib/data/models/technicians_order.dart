class TechniciansOrderList {
  final bool status;
  final List<TechniciansOrder> data;

  TechniciansOrderList({required this.status, required this.data});

  factory TechniciansOrderList.fromJson(Map<String, dynamic> json) {
    return TechniciansOrderList(
      status: json['status'],
      data:
          (json['data'] as List)
              .map((e) => TechniciansOrder.fromJson(e))
              .toList(),
    );
  }
}

class TechniciansOrder {
  final int id;
  final int clientId;
  final int? technicianId;
  final int categoryId;
  final int governorateId;
  final int areaId;
  final double lat;
  final double long;
  final String address;
  final String details;
  final String status;
  final String createdAt;
  final String updatedAt;
  final Client client;
  final Category category;
  final List<OrderSubservice> orderSubservices;
  final List<String> orderImages;

  TechniciansOrder({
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
    required this.client,
    required this.category,
    required this.orderSubservices,
    required this.orderImages,
  });

  factory TechniciansOrder.fromJson(Map<String, dynamic> json) {
    return TechniciansOrder(
      id: json['id'],
      clientId: json['client_id'],
      technicianId: json['technician_id'],
      categoryId: json['category_id'],
      governorateId: json['governorate_id'],
      areaId: json['area_id'],
      lat: (json['lat'] as num).toDouble(),
      long: (json['long'] as num).toDouble(),
      address: json['address'],
      details: json['details'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      client: Client.fromJson(json['client']),
      category: Category.fromJson(json['category']),
      orderSubservices:
          (json['order_subservices'] as List)
              .map((e) => OrderSubservice.fromJson(e))
              .toList(),
      orderImages: List<String>.from(json['order_images']),
    );
  }
}

class Client {
  final int id;
  final String? name;
  final String? email;
  final String phone;
  final String profileImage;
  final String role;
  final String firebaseKey;
  final String otpKey;
  final int deleted;
  final String? emailVerifiedAt;
  final String createdAt;
  final String updatedAt;

  Client({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.profileImage,
    required this.role,
    required this.firebaseKey,
    required this.otpKey,
    required this.deleted,
    required this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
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
  final int id;
  final String icon;
  final List<Translation> translations;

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

class OrderSubservice {
  final int id;
  final int orderId;
  final int subcategoryId;
  final String createdAt;
  final String updatedAt;
  final Subcategory subcategory;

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
              .map((e) => Translation.fromJson(e))
              .toList(),
    );
  }
}

class Translation {
  final int id;
  final String languageCode;
  final String name;

  Translation({
    required this.id,
    required this.languageCode,
    required this.name,
  });

  factory Translation.fromJson(Map<String, dynamic> json) {
    return Translation(
      id: json['id'],
      languageCode: json['language_code'],
      name: json['name'],
    );
  }
}


///api/technician/orders
///with token