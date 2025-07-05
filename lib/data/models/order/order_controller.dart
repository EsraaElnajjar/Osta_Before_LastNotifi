import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/order/add_order.dart';
import 'package:osta_app/data/models/order/add_review.dart';
import 'package:osta_app/data/models/order/order.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/data/models/order/order_details.dart';
import 'package:osta_app/data/models/order/order_ticnical.dart';
import 'package:osta_app/data/models/status_message.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'review.dart';

class OrderController {
  final String _myOrderUrlClient = '/api/client/my-orders';
  final String _myOrderUrlTechnical = '/api/technician/orders';
  String _orderDetales(int id) => '/api/show_order_details?order_id=$id';
  final String _getOrderUrl = "/api/technician/orders";
  final String _getPublicOrderUrl = "/api/technician/open-orders";
  final String _getReview = "/api/technician/latest_comments";
  String _getReviewById(int id) =>
      "/api/technician/latest_comments?technician_id=$id";
  final String _addOrderWithTechnician = '/api/orders/with-technician';
  final String _addOrderWithOutTechnician = '/api/orders/without-technician';
  final String _addReview = "/api/client/rate-order";
  Future<List<Order>> getOrder(BuildContext context, String type) async {
    String url = _myOrderUrlClient;
    if (type == 'technical') {
      url = _myOrderUrlTechnical;
    }
    var res = await Api.dioWithToken.get(url).catchError((error) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: url),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });
    List<Order> orders = [];
    if (res.statusCode == 200) {
      if (res.data['status']) {
        orders =
            (res.data['data'] as List)
                .map((e) => Order.fromJson(context, e))
                .toList();
      } else {
        var status = StatusMessage.fromJson(res.data);
        Get.snackbar(
          'خطأ',
          status.message,
          backgroundColor: ColorManager.red,
          colorText: ColorManager.white,
        );
      }
    } else {
      Get.snackbar(
        'خطأ',
        res.statusMessage ?? "",
        backgroundColor: ColorManager.red,
        colorText: ColorManager.white,
      );
    }
    return orders;
  }

  Future<OrderDetails?> getDetails(int id) async {
    var resp = await Api.dioWithToken.get(_orderDetales(id)).catchError((
      error,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: _orderDetales(id)),
        statusCode: 500,
        statusMessage: error.response.data['message'],
      );
    });
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return OrderDetails.fromJson(resp.data['data']);
      } else {
        Get.snackbar('خطأ', resp.data['message']);
      }
    } else {
      Get.back();
      Get.snackbar('خطأ', resp.statusMessage ?? "");
    }
    return null;
  }

  Future<List<OrderTicnical>> getMyOrder() async {
    return await _getticnicalOrder(_getOrderUrl);
  }

  Future<List<OrderTicnical>> getPublicOrder() async {
    return await _getticnicalOrder(_getPublicOrderUrl);
  }

  Future<List<OrderTicnical>> _getticnicalOrder(String url) async {
    var resp = await Api.dioWithToken
        //
        .get(url)
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: url),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return (resp.data['data'] as List)
            .map((e) => OrderTicnical.fromJson(e))
            .toList();
      } else {
        Get.snackbar('خطأ', resp.data['message']);
        return [];
      }
    } else {
      Get.snackbar('خطأ', resp.statusMessage ?? "");
      return [];
    }
  }

  Future<Review?> getReview(String? url, int? userId) async {
    var urls = _getReview;
    if (userId != null) {
      urls = _getReviewById(userId);
    }
    if (url != null) {
      urls = url;
    }
    var resp = await Api.dioWithToken
        .get(urls)
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: urls),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return Review.fromJson(resp.data['data']);
      } else {
        Get.snackbar('خطأ', resp.data['message']);
        return null;
      }
    } else {
      Get.snackbar('خطأ', resp.statusMessage ?? "");
      return null;
    }
  }

  Future<bool> addOrder(AddOrder order) async {
    String url = _addOrderWithOutTechnician;
    var data = await order.getFormDataWithOutTechnician();
    if (order.technicianId != null) {
      url = _addOrderWithTechnician;
      data = await order.getFormDataWithTechnician();
    }
    var resp = await Api.dioWithToken.post(url, data: data).catchError((error) {
      Get.back();
      Get.snackbar('خطأ', error.response.data['error'].toString());
      return dio.Response(
        requestOptions: dio.RequestOptions(),
        statusCode: error.statusCode,
        statusMessage: error.response.data['error'],
      );
    });
    if (resp.statusCode == 201) {
      return true;
    }

    return false;
  }

  Future<bool> addReview(AddReview review) async {
    progressDialog();
    var resp = await Api.dioWithToken
        .post(_addReview, data: review.toData())
        .catchError((error) {
          return dio.Response(
            requestOptions: dio.RequestOptions(),
            statusCode: error.statusCode,
            statusMessage: error.response.data['error'],
          );
        });
    Get.back();
    if (resp.statusCode == 200) {
      return true;
    }
    return false;
  }
}
