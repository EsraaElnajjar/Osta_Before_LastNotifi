class Review {
  final bool status;
  final ReviewData data;

  Review({required this.status, required this.data});

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(status: true, data: ReviewData.fromJson(json));
  }
}

class ReviewData {
  final int currentPage;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;
  final List<Link> links;
  final List<TechnicianComment> comments;

  ReviewData({
    required this.currentPage,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    required this.to,
    required this.total,
    required this.links,
    required this.comments,
  });

  factory ReviewData.fromJson(Map<String, dynamic> json) {
    return ReviewData(
      currentPage: json['current_page'],
      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPage: json['last_page'],
      lastPageUrl: json['last_page_url'],
      nextPageUrl: json['next_page_url'],
      path: json['path'],
      perPage: json['per_page'],
      prevPageUrl: json['prev_page_url'],
      to: json['to'],
      total: json['total'],
      links: List<Link>.from(json['links'].map((link) => Link.fromJson(link))),
      comments: List<TechnicianComment>.from(
        json['data'].map((comment) => TechnicianComment.fromJson(comment)),
      ),
    );
  }
}

class Link {
  final String? url;
  final String label;
  final bool active;

  Link({this.url, required this.label, required this.active});

  factory Link.fromJson(Map<String, dynamic> json) {
    return Link(url: json['url'], label: json['label'], active: json['active']);
  }
}

class TechnicianComment {
  final int id;
  final int orderId;
  final int clientId;
  final int technicianId;
  final int rating;
  final String review;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Client client;

  TechnicianComment({
    required this.id,
    required this.orderId,
    required this.clientId,
    required this.technicianId,
    required this.rating,
    required this.review,
    required this.createdAt,
    required this.updatedAt,
    required this.client,
  });

  factory TechnicianComment.fromJson(Map<String, dynamic> json) {
    return TechnicianComment(
      id: json['id'],
      orderId: json['order_id'],
      clientId: json['client_id'],
      technicianId: json['technician_id'],
      rating: json['rating'],
      review: json['review'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      client: Client.fromJson(json['client']),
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
  final DateTime? emailVerifiedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  Client({
    required this.id,
    this.name,
    this.email,
    required this.phone,
    required this.profileImage,
    required this.role,
    required this.firebaseKey,
    required this.otpKey,
    required this.deleted,
    this.emailVerifiedAt,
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
      emailVerifiedAt:
          json['email_verified_at'] != null
              ? DateTime.parse(json['email_verified_at'])
              : null,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
