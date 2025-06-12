import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:osta_app/data/models/categories/cubit/categories_cubit.dart';
import 'package:osta_app/data/models/order/order.dart';
import 'package:osta_app/data/models/order/order_controller.dart';
import 'package:osta_app/data/models/order/order_details.dart';
import 'package:osta_app/data/models/order/order_ticnical.dart';
import 'package:osta_app/screen/Auth/cubit/auth_cubit.dart';
import 'package:osta_app/screen/Auth/login_screen.dart';
import 'package:osta_app/screen/offer/offer_claint_screen.dart';
import 'package:osta_app/screen/widget/transition_page.dart';

import '../review.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderInitial());
  List<OrderTicnical> myOrder = [];
  List<OrderTicnical> publicOrder = [];
  Future<List<Order>> getOrder(BuildContext context) async {
    if (await BlocProvider.of<AuthCubit>(context).checkToken()) {
      if (context.mounted) {
        var ord = await OrderController().getOrder(context);
        emit(OrderReady());
        return ord;
      } else {
        return [];
      }
    } else {
      getOff(LoginScreen(screen: OfferClaintScreen()));
      return [];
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
}
