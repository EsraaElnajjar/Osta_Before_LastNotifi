class Governorate {
  final int id;
  final String name;
  final List<Area> areas;

  Governorate({required this.id, required this.name, required this.areas});

  factory Governorate.fromJson(Map<String, dynamic> json) {
    return Governorate(
      id: json['id'],
      name: json['name'],
      areas: (json['areas'] as List).map((e) => Area.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'areas': areas.map((e) => e.toJson()).toList(),
  };
}

class Area {
  final int id;
  final String name;

  Area({required this.id, required this.name});

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

///api/governorateswithareas?language_code=ar
///ar,en
///without token
