import 'package:osta_app/data/models/technicians/server_provider_controller.dart';
import 'package:osta_app/screen/home_screen/widget/service_provider_card.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../data/models/order/order.dart';
import '../../offer/widget/order_widget.dart';

class BodyFilterScreen extends StatelessWidget {
  const BodyFilterScreen({
    super.key,
    required this.type,
    this.area,
    this.region,
    this.subCat,
    this.text,
    required this.orders,
  });
  final String type;
  final String? text;
  final int? region;
  final int? area;
  final int? subCat;
  final List<Order> orders;
 // @override
  // Widget build(BuildContext context) {
  //   Future future = ServerProviderController().getServerProvederFilterByText(
  //     text ?? "",
  //   );
  //   switch (type) {
  //     case "text":
  //       {
  //         future = ServerProviderController().getServerProvederFilterByText(
  //           text ?? "",
  //         );
  //       }
  //     case "region":
  //       {
  //         future = ServerProviderController().getServerProvederByRegion(
  //           context,
  //         );
  //       }
  //     case "regionSubCAt":
  //       {
  //         future = ServerProviderController()
  //             .getServerProvederFilterByRegionAndCat(
  //               region ?? 0,
  //               area ?? 0,
  //               subCat ?? 0,
  //             );
  //       }
  //     default:
  //       {
  //         future = ServerProviderController().getServerProvederFilterByText(
  //           text ?? "",
  //         );
  //       }
  //   }
  //   return Padding(
  //     padding: const EdgeInsets.all(20),
  //     child: FutureBuilder(
  //       future: future,
  //       builder:
  //           (context, snapshot) => Skeletonizer(
  //             enabled: snapshot.connectionState == ConnectionState.waiting,
  //             child: ListView.builder(
  //               itemCount: snapshot.data?.length,
  //               itemBuilder:
  //                   (context, index) => ServiceProviderCard(
  //                     serverProviderModel: snapshot.data?[index],
  //                   ),
  //             ),
  //           ),
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {



    if (orders.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.all(5),
        child: ListView.builder(
          itemCount: orders.length,
          itemBuilder: (context, index) => OrderWidget(
            order: orders[index],
            isServiesProvider: true,
          ),
        ),
      );
    } else if (type == 'technical') {
      return Center(child: Text("لا يوجد نتائج مطابقة."));
    }

    // if (type != 'technical') {
    //   return const Center(child: Text("لا توجد طلبات حالياً."));
    // }

    Future future;
    switch (type) {
      case "region":
        //future = ServerProviderController().getServerProvederByRegion(context);
        future = ServerProviderController().getServerProvederFilterByRegion(
          regionId: region ?? 0,
          areaId: area ?? 0,
        );

        break;
      case "regionSubCAt":
        print("rrrrrregion: $region, area: $area, subCat: $subCat");
        future = ServerProviderController().getServerProvederFilterByRegionAndCat(
          region ?? 0,
          area ?? 0,
          subCat ?? 0,
        );
        break;
      case "text":
      default:
        future = ServerProviderController().getServerProvederFilterByText(
          text ?? "",
        );
        break;
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: FutureBuilder(
        future: future,
        builder: (context, snapshot) => Skeletonizer(
          enabled: snapshot.connectionState == ConnectionState.waiting,
          child: ListView.builder(
            itemCount: snapshot.data?.length ?? 0,
            itemBuilder: (context, index) => ServiceProviderCard(
              serverProviderModel: snapshot.data?[index],
            ),
          ),
        ),
      ),
    );
  }



}
