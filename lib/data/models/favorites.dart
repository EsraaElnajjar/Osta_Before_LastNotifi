class Favorite {
  final int id;
  final String name;
  final String profileImage;

  Favorite({required this.id, required this.name, required this.profileImage});

  factory Favorite.fromJson(Map<String, dynamic> json) {
    return Favorite(
      id: json['id'],
      name: json['name'],
      profileImage: json['profile_image'],
    );
  }
}
