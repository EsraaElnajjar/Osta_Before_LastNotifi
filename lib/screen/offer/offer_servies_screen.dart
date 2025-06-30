import 'package:osta_app/data/models/order/order.dart';
import 'package:osta_app/screen/offer/offer_claint_screen.dart';
import 'package:osta_app/screen/offer/widget/order_widget.dart';
import 'package:flutter/material.dart';

class OfferServiesScreen extends StatelessWidget {
  const OfferServiesScreen({super.key, required this.order});
  final Order? order;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: offerAppBar(context),
      body: ListView.builder(
        itemCount: 4,
        itemBuilder:
            (context, index) =>
                OrderWidget(order: order, isServiesProvider: true),
      ),
    );
  }
}
