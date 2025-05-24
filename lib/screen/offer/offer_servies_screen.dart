import 'package:osta_app/screen/offer/offer_claint_screen.dart';
import 'package:osta_app/screen/offer/widget/order_widget.dart';
import 'package:flutter/material.dart';

class OfferServiesScreen extends StatelessWidget {
  const OfferServiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: offerAppBar(context),
      body: ListView.builder(
        itemCount: 4,
        itemBuilder:
            (context, index) => OrderWidget(
              id: 1,
              catygory: 'catygory',
              subCategory: 'subCategory',
              ditals: 'ditals',
              location: 'location',
              media: 2,
              nameOrNumOrder: 'nameOrNumOrder',
              offer: true,
              state: "",
              isServiesProvider: true,
            ),
      ),
    );
  }
}
