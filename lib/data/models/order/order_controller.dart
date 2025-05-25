import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:osta_app/data/hostting/api.dart';
import 'package:osta_app/data/models/order/order.dart';
import 'package:dio/dio.dart' as dio;
import 'package:osta_app/data/models/order/order_details.dart';
import 'package:osta_app/data/models/order/order_ticnical.dart';
import 'package:osta_app/data/models/status_message.dart';
import 'package:osta_app/data/setting/color_manager.dart';
import 'cubit/review.dart';

class OrderController {
  final String _myOrderUrl = '/api/client/my-orders';
  String _orderDetales(int id) => '/api/getalldetails?technician_id=$id';
  final String _getOrderUrl = "/api/technician/orders";
  final String _getPublicOrderUrl = "/api/technician/open-orders";
  String _getReview(int id) => "/api/getTechnicianRatings?technician_id=$id";
  Future<List<Order>> getOrder(BuildContext context) async {
    var res = await Api.dioWithToken.get(_myOrderUrl).catchError((error) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: _myOrderUrl),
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
    var resp = await Api.dioWithOutToken.get(_orderDetales(id)).catchError((
      error,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(path: _orderDetales(id)),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return OrderDetails.fromJson(resp.data['data']);
      } else {
        Get.snackbar('خطأ', resp.data['message']);
      }
    } else {
      Get.snackbar('خطأ', resp.data['message']);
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
        .get(url)
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: _getOrderUrl),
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

  Future<List<Review>> getReview(int id) async {
    var resp = await Api.dioWithToken
        .get(_getReview(id))
        .catchError(
          (error) => dio.Response(
            requestOptions: dio.RequestOptions(path: _getReview(id)),
            statusCode: 500,
            statusMessage: error.response.data['error'],
          ),
        );
    if (resp.statusCode == 200) {
      if (resp.data['status']) {
        return (resp.data['data'] as List)
            .map((e) => Review.fromJson(e))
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
}
