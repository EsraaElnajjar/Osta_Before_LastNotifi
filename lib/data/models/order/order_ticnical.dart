class OrderTicnical {
  final int id;
  final int clientId;
  final int? technicianId;
  final int categoryId;
  final int governorateId;
  final int areaId;
  final double lat;
  final double long;
  final String address;
  final String? details;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Client client;
  final Category category;
  final List<OrderSubservice> orderSubservices;
  final List<OrderImage> orderImages;

  OrderTicnical({
    required this.id,
    required this.clientId,
    this.technicianId,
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

  factory OrderTicnical.fromJson(Map<String, dynamic> json) {
    return OrderTicnical(
      id: json['id'],
      clientId: json['client_id'],
      technicianId: json['technician_id'],
      categoryId: json['category_id'],
      governorateId: json['governorate_id'],
      areaId: json['area_id'],
      lat: double.parse(json['lat'].toString()),
      long: double.parse(json['long'].toString()),
      address: json['address'],
      details: json['details'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      client: Client.fromJson(json['client']),
      category: Category.fromJson(json['category']),
      orderSubservices:
          (json['order_subservices'] as List)
              .map((e) => OrderSubservice.fromJson(e))
              .toList(),
      orderImages:
          (json['order_images'] as List)
              .map((e) => OrderImage.fromJson(e))
              .toList(),
    );
  }
}

class Client {
  final int id;
  final String? name;
  final String? email;
  final String phone;

  Client({required this.id, this.name, this.email, required this.phone});

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class Category {
  final int id;
  final String icon;

  Category({required this.id, required this.icon});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(id: json['id'], icon: json['icon']);
  }
}

class OrderSubservice {
  final int id;
  final int orderId;
  final int subcategoryId;

  OrderSubservice({
    required this.id,
    required this.orderId,
    required this.subcategoryId,
  });

  factory OrderSubservice.fromJson(Map<String, dynamic> json) {
    return OrderSubservice(
      id: json['id'],
      orderId: json['order_id'],
      subcategoryId: json['subcategory_id'],
    );
  }
}

class OrderImage {
  final int id;
  final int orderId;
  final String imagePath;

  OrderImage({
    required this.id,
    required this.orderId,
    required this.imagePath,
  });

  factory OrderImage.fromJson(Map<String, dynamic> json) {
    return OrderImage(
      id: json['id'],
      orderId: json['order_id'],
      imagePath: json['image_path'],
    );
  }
}
