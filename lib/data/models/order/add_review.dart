import 'package:dio/dio.dart' as dio;

class AddReview {
  late int orderId;
  late int ratting;
  late String review;

  AddReview({
    required this.orderId,
    required this.ratting,
    required this.review,
  });

  dio.FormData toData() {
    return dio.FormData.fromMap({
      'order_id': orderId,
      'rating': ratting,
      'review': review,
    });
  }
}
