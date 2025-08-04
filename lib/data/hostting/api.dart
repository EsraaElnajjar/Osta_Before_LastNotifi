import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class Api {
  static String imagePath = 'https://osta.me/storage/app/public/';

  // static String imagePath = 'https://osta.salezeus.com/storage/app/public/';
  // static Dio get dioWithToken {
  //   var storage = GetStorage();
  //   var token = storage.read('token') ?? "";
  //   return Dio(
  //     BaseOptions(
  //       baseUrl: 'https://osta.salezeus.com',
  //       // connectTimeout: Duration(seconds: 5),
  //       // receiveTimeout: Duration(seconds: 3),
  //       headers: {
  //         "authorization": "Bearer $token",
  //         "Accept": "application/vnd.api+json",
  //       },
  //     ),
  //   );
  // }
  static Dio get dioWithToken {
    final storage = GetStorage();
    final token = storage.read('token') ?? "";

    print('🛡️ Dio using token: Bearer $token'); // اطبعيه للتأكيد

    return Dio(
      BaseOptions(
        baseUrl: 'https://osta.me',
        //baseUrl: 'https://paleturquoise-hawk-448502.hostingersite.com/',
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/vnd.api+json",
        },
      ),
    );
  }


  static Dio get dioWithOutToken {
    return Dio(
      BaseOptions(
        baseUrl: 'https://osta.me',
        //baseUrl: 'https://paleturquoise-hawk-448502.hostingersite.com/',
        // connectTimeout: Duration(seconds: 5),
        // receiveTimeout: Duration(seconds: 3),
        headers: {"Accept": "application/vnd.api+json"},
      ),
    );
  }


  //Auth
  static String login = "/api/auth/login";
  static String register = "/api/auth/register";
  static String verifyOtp = "/api/auth/verify-otp";
  static String logout = "/api/logout";
  static String categories = "/api/categories";
  static String areas = "/api/governorateswithareas";
  static String getAllConversations = "/api/messages/";
  static String startConversation(int id) =>
      "/api/messages/start-conversation?user_id=$id";
  static String sendMessage = "/api/messages/send";
  static String topRatedTechnicians = "/api/top-rated-technicians";
  static String loctionTechnicians(double lati, double long) =>
      "/api/nearby-or-by-governorate?latitude=$lati&longitude=$long&language_code=ar";
  static String regionTechnicians(int region, int area) =>
      "/api/nearby-or-by-governorate?governorate_id=$region&area_id=$area";
  static String addToFavorite(int id) =>
      "/api/toggleFavorite?technician_id=$id";
  static String getFavorite = "/api/listFavorites";
  static String testToken = "/api/check-token";
  static String checkProfile = "/api/technician/check-profile";
  static String getFeatures = "/api/features?language_code=ar";
  static String completeProfile = "/api/technician/complete-profile";
  static String completeAdditionalInfo =
      "/api/technician/complete-additional-info";
  static String addOrderWithOuTtechnician = "/api/orders/without-technician";
  static String addOrderWithTtechnician = "/api/orders/with-technician";
  static String techniciansbyfilters = "/api/techniciansbyfilters";
  static String techniciansbyfiltersByText(String text) =>
      "/api/search-technicians?query=$text";
  static String complaints = "/api/complaints";
  static String clientOrder = "/api/client/my-orders";
  static String getUserProFile = '/api/user/profile';
  static String searchTextInput = '/api/search-technicians';
  static String searchOrders = '/api/technician/search-orders';
  //static String deleteOrder(int orderId) => "/api/delete_order?order_id=$orderId";
  static String deleteOrder = "/api/delete_order";
  static String updateOrderStatus = "/api/update_order_status";
  static String rateOrder = "/api/client/rate-order";
  // static String acceptOffer(String type, int id) =>
  //     "/api/technician/order-status?status=$type&order_id=$id";



}
