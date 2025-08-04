class TechnicianProfile {
  final int id;
  final int? userId;
  final String? name;
  final String? profileImage;
  final String? description;
  final String? address;
  final Region? region;
  final Area? area;
  final List<Service>? services;
  final double? distance;
  final int? rating;
  final int? ratingsCount;
  final bool? isFastResponder;
  final List<Feature>? features;
  final List<FAQ>? faqs;
  final List<Review>? topReviews;
  final String? documents;
  final String? type;
  final String? mobile;
  final String? email;
  final double? lat;
  final double? long;

  TechnicianProfile({
    required this.id,
    required this.name,
    required this.profileImage,
    required this.description,
    required this.address,
    required this.region,
    required this.area,
    required this.services,
    required this.rating,
    required this.ratingsCount,
    required this.isFastResponder,
    required this.features,
    required this.faqs,
    required this.topReviews,
    required this.documents,
    required this.type,
    required this.mobile,
    required this.email,
    this.lat,
    this.long,
    this.userId,
    this.distance,
  });

  factory TechnicianProfile.fromJson(Map<String, dynamic> json) {
    return TechnicianProfile(
      id: json['id'],
      name: json['name'],
      profileImage: json['profile_image'],
      description: json['description'],
      documents: json['documents'],
      type: json['type'],
      ratingsCount: json['ratings_count'],
      rating: (json['rating'] as num?)?.toInt(),
      isFastResponder: json['is_fast_responder'],
      region: Region.fromJson(json['region']),
      area: Area.fromJson(json['area']),
      address: json['address'],
      mobile: json.containsKey('phone') ? json['phone'] : null,
      email: json.containsKey('email') ? json['email'] : null,
      userId: json.containsKey('user_id') ? json['user_id'] : null,
      lat:
          json.containsKey('lat') ? double.parse(json['lat'].toString()) : null,
      long:
          json.containsKey('long')
              ? double.parse(json['long'].toString())
              : null,
      distance: (json['distance'] as num?)?.toDouble(),
      services:
          json.containsKey('services')
              ? (json['services'] as List)
                  .map((e) => Service.fromJson(e))
                  .toList()
              : null,
      // features:
      //     json.containsKey('features')
      //         ? (json['features'] as List)
      //             .map((e) => Feature.fromJson(e))
      //             .toList()
      //         : null,
      features:
      json.containsKey('features')
          ? (json['features'] as List).map((e) {
        if (e is String) {
          return Feature(
            id: null,
            translations: [
              FeatureTranslation(
                id: null,
                featureId: null,
                languageCode: null,
                name: e,
              )
            ],
          );
        } else {
          return Feature.fromJson(e);
        }
      }).toList()
          : null,

      faqs:
          json.containsKey('faqs')
              ? (json['faqs'] as List).map((e) => FAQ.fromJson(e)).toList()
              : null,
      topReviews:
          json.containsKey('top_reviews')
              ? (json['top_reviews'] as List)
                  .map((e) => Review.fromJson(e))
                  .toList()
              : null,
    );
  }
}

class Region {
  final int? id;
  final String? name;

  Region({required this.id, required this.name});

  factory Region.fromJson(Map<String, dynamic>? json) {
    return Region(id: json?['id'], name: json?['name']);
  }
}

class Area {
  final int? id;
  final String? name;

  Area({required this.id, required this.name});

  factory Area.fromJson(Map<String, dynamic>? json) {
    return Area(id: json?['id'], name: json?['name']);
  }
}

class Service {
  final String? subcategoryName;
  final String? categoryName;

  Service({required this.subcategoryName, required this.categoryName});

  factory Service.fromJson(Map<String, dynamic>? json) {
    return Service(
      subcategoryName: json?['subcategory_name'],
      categoryName: json?['category_name'],
    );
  }
}

class Feature {
  final int? id;
  final List<FeatureTranslation>? translations;

  Feature({required this.id, required this.translations});

  factory Feature.fromJson(Map<String, dynamic>? json) {
    return Feature(
      id: json?['id'],
      translations:
          (json?['translations'] as List)
              .map((e) => FeatureTranslation.fromJson(e))
              .toList(),
    );
  }
}

class FeatureTranslation {
  final int? id;
  final int? featureId;
  final String? languageCode;
  final String? name;

  FeatureTranslation({
    required this.id,
    required this.featureId,
    required this.languageCode,
    required this.name,
  });

  factory FeatureTranslation.fromJson(Map<String, dynamic>? json) {
    return FeatureTranslation(
      id: json?['id'],
      featureId: json?['feature_id'],
      languageCode: json?['language_code'],
      name: json?['name'],
    );
  }
}

class FAQ {
  final String? question;
  final String? answer;

  FAQ({required this.question, required this.answer});

  factory FAQ.fromJson(Map<String, dynamic>? json) {
    return FAQ(question: json?['question'], answer: json?['answer']);
  }
}

class Review {
  final int? id;
  final int? rating;
  final String? name;
  final String? date;
  final String? profileImage;
  final String? review;

  Review({
    required this.id,
    required this.rating,
    this.name,
    required this.date,
    required this.profileImage,
    required this.review,
  });

  factory Review.fromJson(Map<String, dynamic>? json) {
    return Review(
      id: json?['id'],
      rating: json?['rating'],
      name: json?['name'],
      date: json?['date'],
      profileImage: json?['profile_image'],
      review: json?['review'],
    );
  }
}
