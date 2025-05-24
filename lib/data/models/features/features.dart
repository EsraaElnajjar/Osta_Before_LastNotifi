class Features {
  final int id;
  final String name;

  Features({required this.id, required this.name});

  factory Features.fromJson(Map<String, dynamic> json) {
    return Features(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}

class FeaturesList {
  final bool status;
  final List<Features> data;

  FeaturesList({required this.status, required this.data});

  factory FeaturesList.fromJson(Map<String, dynamic> json) {
    return FeaturesList(
      status: json['status'],
      data: (json['data'] as List).map((e) => Features.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'status': status,
    'data': data.map((e) => e.toJson()).toList(),
  };
}
