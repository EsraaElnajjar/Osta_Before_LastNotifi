class TechnicianProfile {
  final bool status;
  final TechnicianData data;

  TechnicianProfile({required this.status, required this.data});

  factory TechnicianProfile.fromJson(Map<String, dynamic> json) {
    return TechnicianProfile(
      status: json['status'],
      data: TechnicianData.fromJson(json['data']),
    );
  }
}

class TechnicianData {
  final String name;
  final String profileImage;
  final String description;
  final String address;
  final int rating;
  final int ratingsCount;
  final bool isFastResponder;
  final List<Feature> features;
  final List<FAQ> faqs;
  final List<Review> topReviews;

  TechnicianData({
    required this.name,
    required this.profileImage,
    required this.description,
    required this.address,
    required this.rating,
    required this.ratingsCount,
    required this.isFastResponder,
    required this.features,
    required this.faqs,
    required this.topReviews,
  });

  factory TechnicianData.fromJson(Map<String, dynamic> json) {
    return TechnicianData(
      name: json['name'],
      profileImage: json['profile_image'],
      description: json['description'],
      address: json['address'],
      rating: json['rating'],
      ratingsCount: json['ratings_count'],
      isFastResponder: json['is_fast_responder'],
      features:
          (json['features'] as List).map((e) => Feature.fromJson(e)).toList(),
      faqs: (json['faqs'] as List).map((e) => FAQ.fromJson(e)).toList(),
      topReviews:
          (json['top_reviews'] as List).map((e) => Review.fromJson(e)).toList(),
    );
  }
}

class Feature {
  final int id;
  final String createdAt;
  final String updatedAt;
  final List<Translation> translations;

  Feature({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.translations,
  });

  factory Feature.fromJson(Map<String, dynamic> json) {
    return Feature(
      id: json['id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      translations:
          (json['translations'] as List)
              .map((e) => Translation.fromJson(e))
              .toList(),
    );
  }
}

class Translation {
  final int id;
  final int featureId;
  final String languageCode;
  final String name;

  Translation({
    required this.id,
    required this.featureId,
    required this.languageCode,
    required this.name,
  });

  factory Translation.fromJson(Map<String, dynamic> json) {
    return Translation(
      id: json['id'],
      featureId: json['feature_id'],
      languageCode: json['language_code'],
      name: json['name'],
    );
  }
}

class FAQ {
  final String question;
  final String answer;

  FAQ({required this.question, required this.answer});

  factory FAQ.fromJson(Map<String, dynamic> json) {
    return FAQ(question: json['question'], answer: json['answer']);
  }
}

class Review {
  final int id;
  final int rating;
  final String? name;
  final String date;
  final String profileImage;
  final String review;

  Review({
    required this.id,
    required this.rating,
    required this.name,
    required this.date,
    required this.profileImage,
    required this.review,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      rating: json['rating'],
      name: json['name'],
      date: json['date'],
      profileImage: json['profile_image'],
      review: json['review'],
    );
  }
}


///api/getalldetails?technician_id=1
///without token