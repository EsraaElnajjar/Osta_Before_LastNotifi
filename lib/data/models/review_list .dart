class ReviewList {
  final bool status;
  final List<Review> data;

  ReviewList({required this.status, required this.data});

  factory ReviewList.fromJson(Map<String, dynamic> json) {
    return ReviewList(
      status: json['status'],
      data: (json['data'] as List).map((e) => Review.fromJson(e)).toList(),
    );
  }
}

class Review {
  final int id;
  final int orderId;
  final int clientId;
  final int technicianId;
  final int rating;
  final String review;
  final String createdAt;
  final String updatedAt;

  Review({
    required this.id,
    required this.orderId,
    required this.clientId,
    required this.technicianId,
    required this.rating,
    required this.review,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      orderId: json['order_id'],
      clientId: json['client_id'],
      technicianId: json['technician_id'],
      rating: json['rating'],
      review: json['review'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

///api/getTechnicianRatings?technician_id=1
///without token
