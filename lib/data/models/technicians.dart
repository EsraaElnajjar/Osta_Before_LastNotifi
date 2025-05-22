class Technician {
  final int id;
  final String? name;
  final String profileImage;
  final int numRate;
  final int avrRate;
  final Region region;
  final Area area;
  final String address;
  final List<Service> services;
  final List<String> features;

  Technician({
    required this.id,
    required this.name,
    required this.profileImage,
    required this.numRate,
    required this.avrRate,
    required this.region,
    required this.area,
    required this.address,
    required this.services,
    required this.features,
  });

  factory Technician.fromJson(Map<String, dynamic> json) {
    return Technician(
      id: json['id'],
      name: json['name'],
      profileImage: json['profile_image'],
      numRate: json['numRate'],
      avrRate: json['avrRate'],
      region: Region.fromJson(json['region']),
      area: Area.fromJson(json['area']),
      address: json['address'],
      services:
          (json['services'] as List).map((e) => Service.fromJson(e)).toList(),
      features: List<String>.from(json['features']),
    );
  }
}

class Region {
  final int id;
  final String name;

  Region({required this.id, required this.name});

  factory Region.fromJson(Map<String, dynamic> json) {
    return Region(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
}

class Area {
  final int id;
  final String name;

  Area({required this.id, required this.name});

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(id: json['id'] ?? 0, name: json['name'] ?? '');
  }
}

class Service {
  final String subcategoryName;
  final String categoryName;

  Service({required this.subcategoryName, required this.categoryName});

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      subcategoryName: json['subcategory_name'],
      categoryName: json['category_name'],
    );
  }
}
