import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart' as dio;
import 'package:get/get.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/models/order/order.dart';
import 'package:osta_app/data/models/order/order_controller.dart';
import 'package:osta_app/data/models/order/order_details.dart';
import 'package:osta_app/data/models/order/order_ticnical.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/offer/offer_claint_screen.dart';
import 'package:osta_app/screen/widget/progress_dialog.dart';
import 'package:osta_app/screen/widget/transition_page.dart';

import '../../../hostting/api.dart';
import '../review.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  List<Order> orders = [];
  final String _acceptOffer = "/api/client/accept-offer";
  final String _sendOffer = "/api/technician/send-offer";
  OrderCubit() : super(OrderInitial());
  List<OrderTicnical> myOrder = [];
  List<OrderTicnical> publicOrder = [];


  // Future<List<Order>> getOrder(BuildContext context, String type) async {
  //   if (await BlocProvider.of<AuthCubit>(context).checkToken()) {
  //     if (context.mounted) {
  //       var ord = await OrderController().getOrder(context, type);
  //       orders = ord;
  //       emit(OrderReady());
  //       return ord;
  //     } else {
  //       return [];
  //     }
  //   } else {
  //     getOff(LoginScreen(screen: OfferClaintScreen()));
  //     return [];
  //   }
  // }
  Future<List<Order>> getOrder(BuildContext context, String type) async {
    if (await BlocProvider.of<AuthCubit>(context).checkToken()) {
      if (context.mounted) {
        var ord = await OrderController().getOrder(context, type);
        orders = ord;


        emit(OrderSuccess(orders: ord));

        return ord;
      } else {
        return [];
      }
    } else {
      getOff(LoginScreen(screen: OfferClaintScreen()));
      return [];
    }
  }

  void deleteOrderLocally(int orderId) {
    if (state is OrderSuccess) {
      final currentState = state as OrderSuccess;

      final updatedOrders = currentState.orders.where((o) => o.id != orderId).toList();

      emit(OrderSuccess(orders: updatedOrders));
    }
  }




  Future<OrderDetails?> getOrderDetails(int id) async {
    return await OrderController().getDetails(id);
  }

  Future<List<OrderTicnical>> getMyOrder(BuildContext context) async {
    await BlocProvider.of<CategoriesCubit>(context).getcategoryList();
    myOrder = await OrderController().getMyOrder();
    return myOrder;
  }

  Future<List<OrderTicnical>> getPublicOrder(BuildContext context) async {
    await BlocProvider.of<CategoriesCubit>(context).getcategoryList();
    myOrder = await OrderController().getPublicOrder();
    return myOrder;
  }

  Future<Review?> getReview({String? url, int? userId}) async {
    return await OrderController().getReview(url, userId);
  }

  Future<bool> acceptOrder(int offerId, bool accepted) async {
    progressDialog();
    String type = accepted ? 'accepted' : 'canceled';
    var body = dio.FormData.fromMap({'offer_id': offerId, 'decision': type});
    var resp = await Api.dioWithToken.post(_acceptOffer, data: body).catchError(
      (error) {
        return dio.Response(
          requestOptions: dio.RequestOptions(),
          statusCode: 500,
          statusMessage: error.response.data['error'],
        );
      },
    );

    if (resp.statusCode == 200) {
      Get.back();
      Get.snackbar("ملاحظة", resp.data['message']);
      return true;
    }
    Get.back();
    Get.snackbar("خطأ", resp.statusMessage.toString());
    return false;
  }

  Future<bool> sendOffer(int offerId) async {
    progressDialog();
    var body = dio.FormData.fromMap({'order_id': offerId});
    var resp = await Api.dioWithToken.post(_sendOffer, data: body).catchError((
      error,
    ) {
      return dio.Response(
        requestOptions: dio.RequestOptions(),
        statusCode: 500,
        statusMessage: error.response.data['error'],
      );
    });

    if (resp.statusCode == 200) {
      Get.back();
      Get.back();
      Get.snackbar("ملاحظة", resp.data['message']);
      return true;
    }
    Get.back();
    Get.snackbar("خطأ", resp.statusMessage.toString());
    return false;
  }
}
