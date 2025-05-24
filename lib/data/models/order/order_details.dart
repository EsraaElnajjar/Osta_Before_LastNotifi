import 'package:osta_app/data/models/categories/categories.dart';

class OrderDetails {
  final int id;
  final int clientId;
  final int technicianId;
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

  OrderDetails({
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
  });

  factory OrderDetails.fromJson(Map<String, dynamic> json) {
    return OrderDetails(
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
      client: Client.fromJson(json['client']),
      category: Category.fromJson(json['category']),
      orderSubservices:
          (json['order_subservices'] as List)
              .map((subservice) => OrderSubservice.fromJson(subservice))
              .toList(),
    );
  }
}

class Client {
  final int id;
  final String phone;
  final String profileImage;

  Client({required this.id, required this.phone, required this.profileImage});

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'],
      phone: json['phone'],
      profileImage: json['profile_image'],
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
              .map((translation) => Translation.fromJson(translation))
              .toList(),
    );
  }
}

class Translation {
  final int id;
  final int categoryId;
  final String languageCode;
  final String name;

  Translation({
    required this.id,
    required this.categoryId,
    required this.languageCode,
    required this.name,
  });

  factory Translation.fromJson(Map<String, dynamic> json) {
    return Translation(
      id: json['id'],
      categoryId: json['category_id'],
      languageCode: json['language_code'],
      name: json['name'],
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
