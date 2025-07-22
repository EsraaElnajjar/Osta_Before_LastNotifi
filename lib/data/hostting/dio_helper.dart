import 'package:dio/dio.dart';
import 'api.dart';

class DioHelper {
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    bool withToken = true,
  }) async {
    Dio dio = withToken ? Api.dioWithToken : Api.dioWithOutToken;

    return await dio.get(
      url,
      queryParameters: query,
    );
  }
}
