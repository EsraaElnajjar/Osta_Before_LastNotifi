class Governorate {
  final int id;
  final String name;
  final List<AreaRegion> areas;

  Governorate({required this.id, required this.name, required this.areas});

  factory Governorate.fromJson(Map<String, dynamic> json) {
    return Governorate(
      id: json['id'],
      name: json['name'],
      areas:
          (json['areas'] as List).map((e) => AreaRegion.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'areas': areas.map((e) => e.toJson()).toList(),
  };
}

class AreaRegion {
  final int id;
  final String name;

  AreaRegion({required this.id, required this.name});

  factory AreaRegion.fromJson(Map<String, dynamic> json) {
    return AreaRegion(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

///api/governorateswithareas?language_code=ar
///ar,en
///without token
